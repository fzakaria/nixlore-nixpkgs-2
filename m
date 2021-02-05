From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jiten: init at 1.0.0
Date: Fri, 05 Feb 2021 14:38:02 +0000
Message-ID: <110900.rc571011198@nixpkgs.nixlore.dev>
In-Reply-To: <110900.patch.e2066ea46020@nixpkgs.nixlore.dev>
References: <110900@nixpkgs.nixlore.dev> <110900.patch.e2066ea46020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110900#discussion_r571011198
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/jiten/default.nix b/pkgs/applications/misc/jiten/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +  postPatch = ''
> +    patchShebangs bin/jiten
> +    sed -i 's!/bin/bash!'"$(command -v bash)"'!' Makefile jiten/res/jmdict/Makefile
> +  '';
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/jiten \

Wrap `jiten-gui` as well:
```
$ cat result/bin/jiten-gui
#!/bin/bash
exec jiten gui "$@"
```
