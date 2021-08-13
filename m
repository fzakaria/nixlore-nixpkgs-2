From: "Geoff Reedy" <geoff@programmer-monk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unipicker: use absolute path for fzf
Date: Fri, 13 Aug 2021 15:59:54 +0000
Message-ID: <133784.patch.28d83087819f@nixpkgs.nixlore.dev>
In-Reply-To: <133784@nixpkgs.nixlore.dev>
References: <133784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133784/commits/28d83087819f8be898a8bd4c659763ebf4f95d04
X-GitHub-Login: greedy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unipicker referenced fzf without an absolute path so even though it is included in buildInputs the package does not work out-of-the-box. The reference is replaced with an absolute path.

Fixes #133775
---
 pkgs/applications/misc/unipicker/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/unipicker/default.nix b/pkgs/applications/misc/unipicker/default.nix
index 7ec284f402d1..718548842723 100644
--- a/pkgs/applications/misc/unipicker/default.nix
+++ b/pkgs/applications/misc/unipicker/default.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation rec {
    preInstall = ''
       substituteInPlace unipicker --replace "/etc/unipickerrc" "$out/etc/unipickerrc"
       substituteInPlace unipickerrc --replace "/usr/local" "$out"
+      substituteInPlace unipicker --replace "fzf" "${fzf}/bin/fzf"
+      substituteInPlace unipickerrc --replace "fzf" "${fzf}/bin/fzf"
    '';
 
    makeFlags = [
