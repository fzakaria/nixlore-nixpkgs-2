From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchMavenArtifact: support artifact classifier syntax
Date: Sat, 28 Nov 2020 15:11:14 +0000
Message-ID: <103755.c735242583@nixpkgs.nixlore.dev>
In-Reply-To: <103755@nixpkgs.nixlore.dev>
References: <103755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103755#issuecomment-735242583
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this myself, however I would suggest just adding the attribute, as the `$` notation is a Clojure thing and I believe it should be handled in `clj2nix` instead. E.g. it should generate the attribute and strip the `$` part. See:
- https://clojure.org/reference/deps_and_cli#_dependencies
- http://maven.apache.org/pom.html#dependencies
```patch
From 16430125c3c720fa6025e6c4fc80118816b7fe3f Mon Sep 17 00:00:00 2001
From: Terje Larsen <terlar@gmail.com>
Date: Sat, 28 Nov 2020 16:07:05 +0100
Subject: [PATCH] fetchMavenArtifact: support classifier attribute

---
 pkgs/build-support/fetchmavenartifact/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchmavenartifact/default.nix b/pkgs/build-support/fetchmavenartifact/default.nix
index 583a9ea396c..42ad7603a8f 100644
--- a/pkgs/build-support/fetchmavenartifact/default.nix
+++ b/pkgs/build-support/fetchmavenartifact/default.nix
@@ -17,6 +17,8 @@ args@
   artifactId
 , # Example: "4.3.6"
   version
+, # Example: "jdk11"
+  classifier ? null
 , # List of maven repositories from where to fetch the artifact.
   # Example: [ http://oss.sonatype.org/content/repositories/public ].
   repos ? defaultRepos
@@ -48,7 +50,7 @@ let
       (replaceChars ["."] ["/"] groupId)
       artifactId
       version
-      "${artifactId}-${version}.jar"
+      "${artifactId}-${version}-${optionalString (!isNull classifier) "-${classifier}"}.jar"
     ];
   urls_ =
     if url != "" then [url]
@@ -56,7 +58,7 @@ let
     else map mkJarUrl repos;
   jar =
     fetchurl (
-      builtins.removeAttrs args ["groupId" "artifactId" "version" "repos" "url" ]
+      builtins.removeAttrs args ["groupId" "artifactId" "version" "classifier" "repos" "url" ]
         // { urls = urls_; name = "${name_}.jar"; }
     );
 in
-- 
2.28.0
```
Then with clj2nix it could be used as such:
```nix
    {
      name = "com.google.inject/guice";
      path = pkgs.fetchMavenArtifact {
        inherit repos;
        artifactId = "guice";
        groupId = "com.google.inject";
        sha512 =
          "9af46efaacfa911f4f337785ef75df2013eecc64af3842d10df97f453b84d0e7990d3e981c27f315184390355744f4b8857eb87b5a45e24549251da4c4d387d9";
        version = "4.0";
        classifier = "no_aop";
      };
    }
```
