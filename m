From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyQt6: init at 6.4.0
Date: Sun, 21 Aug 2022 00:41:00 +0000
Message-ID: <186689.rc950765728@nixpkgs.nixlore.dev>
In-Reply-To: <186689.rc950749477@nixpkgs.nixlore.dev>
References: <186689@nixpkgs.nixlore.dev> <186689.rc950749477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186689#discussion_r950765728
X-GitHub-Login: SuperSandro2000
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

preConfigure should always be a multiline string so this should be safe.

> I've seen this style in nixpkgs fairly often, why change it?

newer things are written like this more often.
