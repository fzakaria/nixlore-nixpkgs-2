From: "Josh Bennett" <31481092+joshuajbennett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Improve caching for multiLayered docker builds
Date: Tue, 21 Jun 2022 20:22:28 +0000
Message-ID: <178482.patch.ae88b18ac592@nixpkgs.nixlore.dev>
In-Reply-To: <178482@nixpkgs.nixlore.dev>
References: <178482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178482/commits/ae88b18ac5921c4d1e6e2334e4284d46e359eb14
X-GitHub-Login: joshuajbennett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bottom layer of a multiLayered build will often be the actual binary we are building, which is what changes from commit to commit when a repository is changed. Other layers are placed higher on the list because they have more dependency points on the scoring system. This means that the most frequently changing layer (the application binary) ends up being lumped in with a bunch of other dependencies if we have more than 125 layers in the container, which is pretty inefficient when pushing new containers.

This changes re-prioritizes the final item on the list by putting it in its own layer, improving docker layer efficiency substantially.

Example script I used to prove out this change:
```
paths() {
            cat paths.json
         }

for availableLayers in 1 2 3 4 5
do
  echo "Testing with $availableLayers number of layers:"
  store_layers_original="$(
              paths |
                  jq -sR --argjson maxLayers $availableLayers '
                  rtrimstr("\n") | split("\n")
                    | (.[:$maxLayers-1] | map([.])) + [ .[$maxLayers-1:] ]
                    | map(select(length > 0))
                '
            )"
  echo "Original output"
  echo $store_layers_original | jq

  store_layers="$(
              if [[ $availableLayers -eq 1 ]]; then
                  paths |
                      jq -sR '
                      rtrimstr("\n") | split("\n")
                        | (.[:0] | map([.])) + [ .[0:] ]
                        | map(select(length > 0))
                    '
              else
                  paths |
                      jq -sR --argjson maxLayers $availableLayers '
                      rtrimstr("\n") | split("\n")
                        | (.[:$maxLayers-2] | map([.])) + [ .[$maxLayers-2:-1] ] + [ [.[-1]] ]
                        | map(select(length > 0))
                    '
              fi
            )"
  echo "Revised output, prioritizing the final layer on its own."
  echo $store_layers | jq
  echo " "
  echo " "
done
```
I also wrote a paths.json file to disk with these contents:
```
first
second
third
fourth
```
Sample output:
```
./script.sh
Testing with 1 number of layers:
Original output
[
  [
    "first",
    "second",
    "third",
    "fourth"
  ]
]
Revised output, prioritizing the final layer on its own.
[
  [
    "first",
    "second",
    "third",
    "fourth"
  ]
]


Testing with 2 number of layers:
Original output
[
  [
    "first"
  ],
  [
    "second",
    "third",
    "fourth"
  ]
]
Revised output, prioritizing the final layer on its own.
[
  [
    "first",
    "second",
    "third"
  ],
  [
    "fourth"
  ]
]


Testing with 3 number of layers:
Original output
[
  [
    "first"
  ],
  [
    "second"
  ],
  [
    "third",
    "fourth"
  ]
]
Revised output, prioritizing the final layer on its own.
[
  [
    "first"
  ],
  [
    "second",
    "third"
  ],
  [
    "fourth"
  ]
]


Testing with 4 number of layers:
Original output
[
  [
    "first"
  ],
  [
    "second"
  ],
  [
    "third"
  ],
  [
    "fourth"
  ]
]
Revised output, prioritizing the final layer on its own.
[
  [
    "first"
  ],
  [
    "second"
  ],
  [
    "third"
  ],
  [
    "fourth"
  ]
]


Testing with 5 number of layers:
Original output
[
  [
    "first"
  ],
  [
    "second"
  ],
  [
    "third"
  ],
  [
    "fourth"
  ]
]
Revised output, prioritizing the final layer on its own.
[
  [
    "first"
  ],
  [
    "second"
  ],
  [
    "third"
  ],
  [
    "fourth"
  ]
]
```
---
 pkgs/build-support/docker/default.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 75e0d52d921b..4b0e771d6545 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -952,13 +952,21 @@ rec {
           # when the number of layers equals:
           #      maxLayers-1, maxLayers, and maxLayers+1, 0
           store_layers="$(
-            paths |
-              jq -sR '
-                rtrimstr("\n") | split("\n")
-                  | (.[:$maxLayers-1] | map([.])) + [ .[$maxLayers-1:] ]
+            if [[ $availableLayers -eq 1 ]]; then
+              paths |
+                jq -sR '
+                  rtrimstr("\n") | split("\n")
+                  | (.[:0] | map([.])) + [ .[0:] ]
                   | map(select(length > 0))
-              ' \
-                --argjson maxLayers "$availableLayers"
+                '
+            else
+              paths |
+                jq -sR --argjson maxLayers $availableLayers '
+                  rtrimstr("\n") | split("\n")
+                  | (.[:$maxLayers-2] | map([.])) + [ .[$maxLayers-2:-1] ] + [ [.[-1]] ]
+                  | map(select(length > 0))
+                '
+            fi
           )"
 
           cat ${baseJson} | jq '
