From: "gfrascadorio" <gfrascadorio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleuthkit: add build for JNI libraries
Date: Thu, 23 Sep 2021 22:35:05 +0000
Message-ID: <138894.rc715200612@nixpkgs.nixlore.dev>
In-Reply-To: <138894.rc714294892@nixpkgs.nixlore.dev>
References: <138894@nixpkgs.nixlore.dev> <138894.rc714294892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138894#discussion_r715200612
X-GitHub-Login: gfrascadorio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/sleuthkit/default.nix b/pkgs/tools/system/sleuthkit/default.nix
> @@ -17,17 +55,34 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = [ libewf afflib openssl zlib ];
>  
> -  # Hack to fix the RPATH.
> +  # Hack to fix the RPATH
>    preFixup = "rm -rf */.libs";
>  
> -  meta = {
> +  IVY_HOME = "/build/.ant";

Since mktemp (and NIX_BUILD_TOP?) are shell expressions, not nix expressions, I had to define IVY_HOME and ant_args in a preUnpack and preBuild since they won't evaluate in a attribute assignment.
I ended up using NIX_BUILD_TOP.
