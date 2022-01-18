From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hlint: add manpage
Date: Tue, 18 Jan 2022 10:32:14 +0000
Message-ID: <155382.rc786615786@nixpkgs.nixlore.dev>
In-Reply-To: <155382.patch.2bf681223363@nixpkgs.nixlore.dev>
References: <155382@nixpkgs.nixlore.dev> <155382.patch.2bf681223363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155382#discussion_r786615786
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -818,6 +818,12 @@ self: super: builtins.intersectAttrs super {
>      platforms = pkgs.lib.platforms.x86;
>    } super.geomancy;
>  
> +  hlint = overrideCabal (drv: {
> +    postInstall = ''
> +      install -Dm644 data/hlint.1 -t "$out/share/man"

Oh, also completely missed this: needs to go into the `man1` subdirectory or man page viewers won't find it:

```suggestion
      install -Dm644 data/hlint.1 -t "$out/share/man/man1"
```
