From: "malbarbo" <malbarbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozart2: use default jdk and add mozart2WithGui derivation.
Date: Mon, 20 Jun 2022 11:54:54 +0000
Message-ID: <176892.rc901580619@nixpkgs.nixlore.dev>
In-Reply-To: <176892.rc897124131@nixpkgs.nixlore.dev>
References: <176892@nixpkgs.nixlore.dev> <176892.rc897124131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176892#discussion_r901580619
X-GitHub-Login: malbarbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mozart/default.nix b/pkgs/development/compilers/mozart/default.nix
> @@ -1,91 +1,31 @@
> [...]
> +  phases = [ "unpackPhase" "installPhase" "fixupPhase" ];
>  
> -  postConfigure = ''
> -    cp ${bootcompiler} bootcompiler/bootcompiler.jar
> +  installPhase = ''
> +    install -D opi/emacs/oz $out/bin/oz
> +  '' + lib.optionalString installDesktop ''
> +    cp -r distrib/share/ $out/share

I didn't know this function, thank you for pointing it out. But considering that the desktop files are not presented by mozart2-unwrapped, can it still be used?
