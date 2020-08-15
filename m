From: "Philipp" <philipp+dev@xndr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/security.acme: Report KEY_CHANGED on chmod/chown changes.
Date: Sat, 15 Aug 2020 12:22:31 +0000
Message-ID: <95498.patch.6df4aab49892@nixpkgs.nixlore.dev>
In-Reply-To: <95498@nixpkgs.nixlore.dev>
References: <95498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95498/commits/6df4aab498927604ed53a6cebb2fc953977562ce
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/acme.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
index 1f63e7b88bd5..c4ef5198d66c 100644
--- a/nixos/modules/security/acme.nix
+++ b/nixos/modules/security/acme.nix
@@ -366,8 +366,13 @@ in
                             cat key.pem fullchain.pem > full.pem
                           fi
 
-                          chmod ${fileMode} *.pem
-                          chown '${data.user}:${data.group}' *.pem
+                          if [[ $(chmod -c ${fileMode} *.pem) ]]; then
+                            KEY_CHANGED=yes
+                          fi
+                          if [[ $(chown -c '${data.user}:${data.group}' *.pem) ]]; then
+                            KEY_CHANGED=yes
+                          fi
+
 
                           if [ "$KEY_CHANGED" = "yes" ]; then
                             : # noop in case postRun is empty
