From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] zoom.us: darwin support
Date: Tue, 05 Apr 2022 18:03:14 +0000
Message-ID: <166428.rc843118544@nixpkgs.nixlore.dev>
In-Reply-To: <166428.patch.38aec67f6a93@nixpkgs.nixlore.dev>
References: <166428@nixpkgs.nixlore.dev> <166428.patch.38aec67f6a93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166428#discussion_r843118544
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
> @@ -71,21 +89,43 @@ stdenv.mkDerivation rec {
> [...]
> +  x86_64-linux = ''
>      runHook preInstall
>      mkdir $out
>      tar -C $out -xf $src
>      mv $out/usr/* $out/
>      runHook postInstall
>    '';
> +  }.${stdenv.hostPlatform.system};

Perhaps in this case, to avoid code duplication, it'd be better to use `if stdenv.isDarwin then` and `else` for the Linux code. Share the `runHook` lines between the two.
