From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iaito: 5.7.0 -> 5.7.2
Date: Mon, 01 Aug 2022 22:55:25 +0000
Message-ID: <184625.rc934978142@nixpkgs.nixlore.dev>
In-Reply-To: <184625.rc934971047@nixpkgs.nixlore.dev>
References: <184625@nixpkgs.nixlore.dev> <184625.rc934971047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184625#discussion_r934978142
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/iaito/default.nix b/pkgs/tools/security/iaito/default.nix
> @@ -1,61 +1,65 @@
> [...]
>    buildInputs = [ radare2 qtbase ];
>  
> -  postPatch = ''
> -    substituteInPlace Makefile \
> -      --replace "git submodule update --init" ""
> +  postUnpack = ''
> +    sourceRoot=$sourceRoot/src
>    '';

I've tried that but it didn't work. I've asked people around on IRC and they suggested me to use this.
