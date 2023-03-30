From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] cross fixes
Date: Thu, 30 Mar 2023 15:38:19 +0000
Message-ID: <223142.rc1153450054@nixpkgs.nixlore.dev>
In-Reply-To: <223142.rc1148687272@nixpkgs.nixlore.dev>
References: <223142@nixpkgs.nixlore.dev> <223142.rc1148687272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223142#discussion_r1153450054
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gmime/2.nix b/pkgs/development/libraries/gmime/2.nix
> @@ -24,6 +26,10 @@ stdenv.mkDerivation rec {
>        --replace /bin/mkdir mkdir
>    '';
>  
> +  preConfigure = lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
> +    cp ${if stdenv.hostPlatform.isMusl then ./musl-iconv-detect.h else ./iconv-detect.h} ./iconv-detect.h

there's no special emulator for musl so it won't work
