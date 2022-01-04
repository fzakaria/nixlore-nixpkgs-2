From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roc-toolkit: fix aarch64-linux build
Date: Tue, 04 Jan 2022 22:30:00 +0000
Message-ID: <153519.rc778430385@nixpkgs.nixlore.dev>
In-Reply-To: <153519.patch.dac33ebc3fa1@nixpkgs.nixlore.dev>
References: <153519@nixpkgs.nixlore.dev> <153519.patch.dac33ebc3fa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153519#discussion_r778430385
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/roc-toolkit/default.nix b/pkgs/development/libraries/audio/roc-toolkit/default.nix
> @@ -49,6 +49,10 @@ stdenv.mkDerivation rec {
>         else [ "--with-libraries=${openfec}/lib"
>                "--with-openfec-includes=${openfec.dev}/include" ]);
>  
> +  prePatch = if stdenv.isAarch64 then "

i would prefer a `lib.optionalString` instead of an `if`/`else`.
