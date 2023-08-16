From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/environment: stop setting ASPELL_CONF
Date: Wed, 16 Aug 2023 01:19:44 +0000
Message-ID: <249432.patch.1c704628dc81@nixpkgs.nixlore.dev>
In-Reply-To: <249432@nixpkgs.nixlore.dev>
References: <249432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249432/commits/1c704628dc81063664db9dcac8d0d90612166d8f
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We set[1] ASPELL_CONF to the last nix profile containing lib/aspell in
2013.  In 2017, aspell is patched[2] to search NIX_PROFILES, which
makes [1] not needed any more.

Deleting it is also agreed in this discussion[3].

[1]: 0192c027203efa9b7b4d6516d8d5ae322e76c6bd
[2]: ba4cefe4ae70cfb9121281f508ed5d9fa9dbc662
[3]: https://github.com/NixOS/nixpkgs/pull/30234
---
 nixos/modules/programs/environment.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/nixos/modules/programs/environment.nix b/nixos/modules/programs/environment.nix
index a448727be778..3fbda153e0b4 100644
--- a/nixos/modules/programs/environment.nix
+++ b/nixos/modules/programs/environment.nix
@@ -51,13 +51,6 @@ in
 
     environment.extraInit =
       ''
-         unset ASPELL_CONF
-         for i in ${concatStringsSep " " (reverseList cfg.profiles)} ; do
-           if [ -d "$i/lib/aspell" ]; then
-             export ASPELL_CONF="dict-dir $i/lib/aspell"
-           fi
-         done
-
          export NIX_USER_PROFILE_DIR="/nix/var/nix/profiles/per-user/$USER"
          export NIX_PROFILES="${concatStringsSep " " (reverseList cfg.profiles)}"
       '';
