From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] noto-fonts-monochrome-emoji: Handle 403 errors in update script
Date: Sat, 09 Sep 2023 01:52:45 +0000
Message-ID: <254149.patch.98d30d8715a6@nixpkgs.nixlore.dev>
In-Reply-To: <254149@nixpkgs.nixlore.dev>
References: <254149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254149/commits/98d30d8715a60fcfcb015b13645675c15347b7da
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/noto-fonts/noto-emoji.py | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/data/fonts/noto-fonts/noto-emoji.py b/pkgs/data/fonts/noto-fonts/noto-emoji.py
index 31e27d922220..9f1eadd95bca 100755
--- a/pkgs/data/fonts/noto-fonts/noto-emoji.py
+++ b/pkgs/data/fonts/noto-fonts/noto-emoji.py
@@ -135,6 +135,15 @@ if __name__ == "__main__":
             case KeyError if exn.args[0] == environVar:
                 print(f"No '{environVar}' in the environment, "
                        "skipping metadata update")
+
+            case HTTPError if exn.getcode() == 403:
+                print("Got HTTP 403 (Forbidden)")
+                if apiToken != '':
+                    print("Your Google API key appears to be valid "
+                          "but does not grant access to the fonts API.")
+                    print("Aborting!")
+                    raise SystemExit(1)
+
             case HTTPError if exn.getcode() == 400:
                 # Printing the supposed token should be fine, as this is
                 #  what the API returns on invalid tokens.
