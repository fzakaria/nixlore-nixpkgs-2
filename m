From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] nixos/shells-pkgs: added environment.shellPkgs option
Date: Wed, 24 Mar 2021 21:48:03 +0000
Message-ID: <110762.rc600896506@nixpkgs.nixlore.dev>
In-Reply-To: <110762.patch.eb60f5c65dff@nixpkgs.nixlore.dev>
References: <110762@nixpkgs.nixlore.dev> <110762.patch.eb60f5c65dff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110762#discussion_r600896506
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/direnv/default.nix b/pkgs/tools/misc/direnv/default.nix
> @@ -16,15 +15,25 @@ buildGoModule rec {
> [...]
> +
>    installPhase = ''
> -    make install PREFIX=$out
> +        make install PREFIX=$out
> +        ${lib.concatMapStrings
> +    (
> +        sh: ''
> +          $out/bin/direnv hook ${sh} > $${sh}_interactiveShellInit

`$${foo}` escapes the `${foo}`.

```suggestion
          $out/bin/direnv hook ${sh} > ''$${sh}_interactiveShellInit
```
