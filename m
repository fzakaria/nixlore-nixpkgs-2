From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Sun, 06 Dec 2020 09:41:22 +0000
Message-ID: <89775.rc537000138@nixpkgs.nixlore.dev>
In-Reply-To: <89775.patch.5b91d4ab6574@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev> <89775.patch.5b91d4ab6574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#discussion_r537000138
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/android.section.md b/doc/languages-frameworks/android.section.md
> @@ -216,25 +246,22 @@ In addition to prebuilt APKs, you can also bind the APK parameter to a
> [...]
>  
> -A shell script in the `pkgs/development/mobile/androidenv/` sub directory can be used to retrieve all
> +A shell script in the `pkgs/development/mobile/androidenv/` subdirectory can be used to retrieve all
>  possible options:
>  
>  ```bash
> -sh ./querypackages.sh packages build-tools
> +sh ./querypackages.sh packages

This should not be called with sh, its a nix-shell.

```suggestion
./querypackages.sh packages
```
