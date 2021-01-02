From: "ryneeverett" <ryneeverett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nixos/firejail: canonicalize wrapped binary path
Date: Sat, 02 Jan 2021 08:36:06 +0000
Message-ID: <108204.patch.4cd868cd0b97@nixpkgs.nixlore.dev>
In-Reply-To: <108204@nixpkgs.nixlore.dev>
References: <108204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108204/commits/4cd868cd0b973c41a5cad704af7b35e7d3864766
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many packages have symlinked aliases which don't work when just passing
the binary name to firejail, presumably because the binary name points
to the firejailed wrapper which results in the firejailed wrapper
calling another firejailed wrapper.

For example, before this change the libreoffice wrapper called "firejail
soffice" where the soffice wrapper called "firejail /nix/store...soffice".
The soffice wrapper worked but the libreoffice wrapper yielded:

    firejail: /nix/store/v6l2sacryfr88yqq0pq7sia8wfgm9q31-wrapper.c:203: main: Assertion `!(st.st_mode & S_ISUID) || (st.st_uid == geteuid())' failed.
---
 nixos/modules/programs/firejail.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/firejail.nix b/nixos/modules/programs/firejail.nix
index 05da7a26f7f0..337e76a716bb 100644
--- a/nixos/modules/programs/firejail.nix
+++ b/nixos/modules/programs/firejail.nix
@@ -46,7 +46,7 @@ let
         [[ -d "$out/share/applications" ]] && grep -q -R Exec=/ "$out/share/applications" && \
           >&2 echo -e "\033[1mERROR: ${pkg.name} desktop file cannot be firejailed because it specifies an absolute path to the unwrapped binary. Please use wrappedBinaries or better yet fix the ${pkg.name} desktop file in nixpkgs and/or upstream.\033[0m" && exit 1
         for bin in $(find "$out/bin" -type l); do
-          oldbin="$(readlink "$bin")"
+          oldbin="$(realpath "$bin")"
           rm "$bin"
           cat <<_EOF >"$bin"
         #! ${pkgs.runtimeShell} -e
