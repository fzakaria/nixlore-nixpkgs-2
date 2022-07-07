From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add derivation for ocs-url
Date: Thu, 07 Jul 2022 20:50:45 +0000
Message-ID: <180348.rc916271150@nixpkgs.nixlore.dev>
In-Reply-To: <180348.patch.1087880e0b8f@nixpkgs.nixlore.dev>
References: <180348@nixpkgs.nixlore.dev> <180348.patch.1087880e0b8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180348#discussion_r916271150
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ocs-url/default.nix b/pkgs/tools/misc/ocs-url/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  sourceRoot = "ocs-url";
> +  dontWrapQtApps = true;
> +
> +  buildInputs = with libsForQt5.qt5;
> +    [ qtbase qtsvg qtquickcontrols qmake ] ++ [ git ];
> +
> +  buildPhase = ''
> +    source $stdenv/setup

`source $stdenv/setup` should already be present at build execution. Why do you need it?
