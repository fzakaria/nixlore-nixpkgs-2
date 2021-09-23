From: "gfrascadorio" <gfrascadorio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleuthkit: add build for JNI libraries
Date: Thu, 23 Sep 2021 22:40:00 +0000
Message-ID: <138894.rc715202573@nixpkgs.nixlore.dev>
In-Reply-To: <138894.rc714294900@nixpkgs.nixlore.dev>
References: <138894@nixpkgs.nixlore.dev> <138894.rc714294900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138894#discussion_r715202573
X-GitHub-Login: gfrascadorio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/sleuthkit/default.nix b/pkgs/tools/system/sleuthkit/default.nix
> @@ -17,17 +55,34 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  # Hack to fix the RPATH.
> +  # Hack to fix the RPATH
>    preFixup = "rm -rf */.libs";
>  
> -  meta = {
> +  IVY_HOME = "/build/.ant";
> +  JAVA_HOME = "${openjdk}";

I set JAVA_HOME in preUnpack too, so I kept the ${openjdk}
