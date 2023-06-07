From: "Ch1keen" <Ch1keen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ronin: 2.0.1 -> 2.0.3
Date: Wed, 07 Jun 2023 13:40:51 +0000
Message-ID: <236278.rc1221624039@nixpkgs.nixlore.dev>
In-Reply-To: <236278.rc1219823796@nixpkgs.nixlore.dev>
References: <236278@nixpkgs.nixlore.dev> <236278.rc1219823796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236278#discussion_r1221624039
X-GitHub-Login: Ch1keen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ronin/default.nix b/pkgs/tools/security/ronin/default.nix
> @@ -12,8 +12,18 @@ bundlerApp {
> [...]
> +    # ruby-yasm requires that yasm binary is in $PATH
> +    "yasm"
>    ];
>  
> +  buildInputs = [ pkgs.yasm ];
> +
> +  postBuild = ''
> +    cp ${lib.makeBinPath [ pkgs.yasm ]}/yasm $out/bin

Thank you so much, your suggestion is super helpful to me!

After a whole day searching, I found the `makeWrapper` is a tool for executables. but the `ronin-code-asm` is a library that requires `yasm` executable in `$PATH`.

`makeWrapper` fixed the problem when I run `ronin irb`(irb is an interactive ruby shell) and import the library by `require 'ronin/code/asm'` so I committed a fixed code, but it didn't fix it when I simply use it as a normal library.

Do you have any thoughts or advices?
