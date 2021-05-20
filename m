From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk2: cap MACOSX_DEPLOYMENT_TARGET at 10.16
Date: Thu, 20 May 2021 01:10:02 +0000
Message-ID: <123726.rc635679400@nixpkgs.nixlore.dev>
In-Reply-To: <123726.rc635659141@nixpkgs.nixlore.dev>
References: <123726@nixpkgs.nixlore.dev> <123726.rc635659141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123726#discussion_r635679400
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/2.x.nix b/pkgs/development/libraries/gtk/2.x.nix
> @@ -61,6 +61,10 @@ stdenv.mkDerivation rec {
>      ++ optionals cupsSupport [ cups ]
>      ++ optionals stdenv.isDarwin [ AppKit Cocoa ];
>  
> +  preConfigure = lib.optionalString (lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11" && stdenv.isDarwin) ''
> +    MACOSX_DEPLOYMENT_TARGET=10.16
> +  '';

Updated. Now darwin shows zero rebuilds due to this only really affecting `aarch64-darwin`, not `x86_64-darwin`, which is evaluated by ofborg. Same thing with #123728 and #123729.
