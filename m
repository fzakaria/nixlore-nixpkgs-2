From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyQt6: init at 6.4.0
Date: Sun, 21 Aug 2022 00:03:54 +0000
Message-ID: <186689.rc950763300@nixpkgs.nixlore.dev>
In-Reply-To: <186689.rc950749477@nixpkgs.nixlore.dev>
References: <186689@nixpkgs.nixlore.dev> <186689.rc950749477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186689#discussion_r950763300
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
> @@ -32,9 +38,48 @@ stdenv.mkDerivation (args // {
> [...]
>      fi
> +    fixQtBuiltinPaths $out/lib "*.pr?"
>      ${args.postInstall or ""}
>    '';
>  
> +  preConfigure = ''
> +    ${args.preConfigure or ""}
> +

This will slightly change the meaning and not guarantee a newline where it ought to be at the end

I've seen this style in nixpkgs fairly often, why change it?
