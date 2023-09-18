From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmdb: don't attempt the .so if static, as it would fail
Date: Mon, 18 Sep 2023 13:29:57 +0000
Message-ID: <255693.c1723413684@nixpkgs.nixlore.dev>
In-Reply-To: <255693@nixpkgs.nixlore.dev>
References: <255693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255693#issuecomment-1723413684
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Sep 17, 2023 at 04:23:40PM +0200, Vladimír Čunát wrote:
>---
> pkgs/development/libraries/lmdb/default.nix | 5 +++++
> 1 file changed, 5 insertions(+)
>
>diff --git a/pkgs/development/libraries/lmdb/default.nix b/pkgs/development/libraries/lmdb/default.nix
>index 21f07337fab4d5..99296b63a72798 100644
>--- a/pkgs/development/libraries/lmdb/default.nix
>+++ b/pkgs/development/libraries/lmdb/default.nix
>@@ -17,6 +17,11 @@ stdenv.mkDerivation rec {
>   patches = [ ./hardcoded-compiler.patch ./bin-ext.patch ];
>   patchFlags = [ "-p3" ];
>
>+  # Don't attempt the .so if static, as it would fail.
>+  postPatch = lib.optionalString stdenv.hostPlatform.isStatic ''
>+    sed 's/^ILIBS\>.*/ILIBS = liblmdb.a/' -i Makefile
>+  '';
>+

LGTM
