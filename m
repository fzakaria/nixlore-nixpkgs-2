From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mandoc: 1.14.5 -> 1.14.6
Date: Thu, 23 Sep 2021 19:25:09 +0000
Message-ID: <138560.rc715089028@nixpkgs.nixlore.dev>
In-Reply-To: <138560.rc715084550@nixpkgs.nixlore.dev>
References: <138560@nixpkgs.nixlore.dev> <138560.rc715084550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138560#discussion_r715089028
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mandoc/default.nix b/pkgs/tools/misc/mandoc/default.nix
> @@ -1,41 +1,73 @@
> [...]
> -    echo $configureLocal > configure.local
> +    printf '%s' "$configureLocal" > configure.local
>    '';
>  
> +  doCheck = executableCross;
> +  checkTarget = "regress";
> +  checkInputs = [ perl ];
> +  preCheck = "patchShebangs regress/regress.pl";

`postPatch` is unsuitable since `perl` is only conditionally included via `checkInputs`, so it may not work when we're actually cross-compiling (at some point).
