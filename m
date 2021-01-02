From: "ryneeverett" <ryneeverett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos/firejail: error out on absolute desktop file
Date: Sat, 02 Jan 2021 08:36:05 +0000
Message-ID: <108204.patch.33aa4834e2fb@nixpkgs.nixlore.dev>
In-Reply-To: <108204@nixpkgs.nixlore.dev>
References: <108204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108204/commits/33aa4834e2fbfe06477d409b3ff8fd1f2b57478e
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per @symphorien's review, it's better to error out when a desktop file
specifies an absolute path to the unwrapped binary than to echo a
warning which will likely be missed.

In cases where the desktop file cannot be wrapped, the same behavior can
be achieved by adding the binaries to wrappedBinaries and doing a
conventional installation of the given package.
---
 nixos/modules/programs/firejail.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/programs/firejail.nix b/nixos/modules/programs/firejail.nix
index 494fbf80f9fb..05da7a26f7f0 100644
--- a/nixos/modules/programs/firejail.nix
+++ b/nixos/modules/programs/firejail.nix
@@ -44,7 +44,7 @@ let
       paths = [ pkg ];
       postBuild = ''
         [[ -d "$out/share/applications" ]] && grep -q -R Exec=/ "$out/share/applications" && \
-          >&2 echo "WARNING: ${pkg.name} desktop file is not firejailed."
+          >&2 echo -e "\033[1mERROR: ${pkg.name} desktop file cannot be firejailed because it specifies an absolute path to the unwrapped binary. Please use wrappedBinaries or better yet fix the ${pkg.name} desktop file in nixpkgs and/or upstream.\033[0m" && exit 1
         for bin in $(find "$out/bin" -type l); do
           oldbin="$(readlink "$bin")"
           rm "$bin"
@@ -120,9 +120,7 @@ in {
         Compared to <option>wrappedBinaries</option>,
         this e.g. has the advantage of providing desktop entries and icons.
         However, you should be careful about using these packages'
-        libraries as they will not be wrapped. Note also that applications may
-        not be firejailed if invoked via a desktop file that specifies an
-        absolute path to the unwrapped binary.
+        libraries as they will not be wrapped.
       '';
     };
   };
