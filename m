From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] closurecompiler: 20200719 -> 20210808
Date: Thu, 19 Aug 2021 17:27:11 +0000
Message-ID: <134783.rc692341104@nixpkgs.nixlore.dev>
In-Reply-To: <134783.patch.c2bc610de008@nixpkgs.nixlore.dev>
References: <134783@nixpkgs.nixlore.dev> <134783.patch.c2bc610de008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134783#discussion_r692341104
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/closure/default.nix b/pkgs/development/compilers/closure/default.nix
> @@ -2,21 +2,21 @@
> [...]
> -    sha256 = "18095i98mk5kc1vpaf6gvmvhiyl2x4zrcwd7ix5l98jydldiz7wx";
> +  closurecompiler = fetchurl {
> +    url = "https://repo1.maven.org/maven2/com/google/javascript/closure-compiler/v${version}/closure-compiler-v${version}.jar";
> +    sha256 = "1cvibvm8l4mp64ml6lpsh3w62bgbr42pi3i7ga8ss0prhr0dsk3y";
>    };
>  
> -  sourceRoot = ".";
> +  phases = [ "installPhase" ];

No, disable the phases you do not want to run.
