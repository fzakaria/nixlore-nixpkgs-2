From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/interpreters/erlang/generic-builder.nix
Date: Thu, 08 Apr 2021 17:06:06 +0000
Message-ID: <118831.patch.be8d304b836c@nixpkgs.nixlore.dev>
In-Reply-To: <118831@nixpkgs.nixlore.dev>
References: <118831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118831/commits/be8d304b836c04c1f71ed66052fd87e563d48509
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/erlang/generic-builder.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
index 30b3bbed50e5..c32a1b038e44 100644
--- a/pkgs/development/interpreters/erlang/generic-builder.nix
+++ b/pkgs/development/interpreters/erlang/generic-builder.nix
@@ -111,9 +111,7 @@ in stdenv.mkDerivation ({
       in writeScript "update.sh" ''
       #!${stdenv.shell}
       set -ox errexit
-      PATH=${
-        lib.makeBinPath [ common-updater-scripts coreutils git gnused ]
-      }
+      PATH=${lib.makeBinPath [ common-updater-scripts coreutils git gnused ]}
       latest=$(list-git-tags https://github.com/erlang/otp.git | sed -n 's/^OTP-${major}/${major}/p' | sort -V | tail -1)
       if [ "$latest" != "${version}" ]; then
         nixpkgs="$(git rev-parse --show-toplevel)"
