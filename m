From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mandoc: 1.14.5 -> 1.14.6
Date: Thu, 23 Sep 2021 19:18:31 +0000
Message-ID: <138560.rc715084550@nixpkgs.nixlore.dev>
In-Reply-To: <138560.patch.03480209d911@nixpkgs.nixlore.dev>
References: <138560@nixpkgs.nixlore.dev> <138560.patch.03480209d911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138560#discussion_r715084550
X-GitHub-Login: SuperSandro2000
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

```suggestion
  postPatch = ''
    patchShebangs regress/regress.pl
  '';
```
