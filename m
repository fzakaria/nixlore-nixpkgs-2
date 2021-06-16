From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] applications/development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 12:41:48 +0000
Message-ID: <126894.rc652649453@nixpkgs.nixlore.dev>
In-Reply-To: <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
References: <126894@nixpkgs.nixlore.dev> <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126894#discussion_r652649453
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/libredirect/default.nix b/pkgs/build-support/libredirect/default.nix
> @@ -1,14 +1,15 @@
> [...]
>  
>    unpackPhase = ''
>      cp ${./libredirect.c} libredirect.c
>      cp ${./test.c} test.c
>    '';
>  
> -  libName = "libredirect" + stdenv.targetPlatform.extensions.sharedLibrary;
> +  libName = "${pname}${stdenv.targetPlatform.extensions.sharedLibrary}";

This probably should not depend on `pname`. Package gets name from the library, not the other way around.
