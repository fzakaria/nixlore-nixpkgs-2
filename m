From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exa: 0.9.0 -> unstable-2021-01-14
Date: Sat, 27 Feb 2021 23:20:16 +0000
Message-ID: <114550.rc584203868@nixpkgs.nixlore.dev>
In-Reply-To: <114550.patch.ed8a3061c5fb@nixpkgs.nixlore.dev>
References: <114550@nixpkgs.nixlore.dev> <114550.patch.ed8a3061c5fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114550#discussion_r584203868
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/exa/default.nix b/pkgs/tools/misc/exa/default.nix
> @@ -1,43 +1,34 @@
> [...]
>      ++ lib.optionals stdenv.isDarwin [ libiconv Security ];
>  
>    outputs = [ "out" "man" ];
>  
>    postInstall = ''
> -    installManPage contrib/man/exa.1
> +    ${pandoc}/bin/pandoc --standalone -f markdown -t man man/exa.1.md > man/exa.1
> +    ${pandoc}/bin/pandoc --standalone -f markdown -t man man/exa_colors.5.md > man/exa_colors.5

```suggestion
    pandoc --standalone -f markdown -t man man/exa.1.md > man/exa.1
    pandoc --standalone -f markdown -t man man/exa_colors.5.md > man/exa_colors.5
```
