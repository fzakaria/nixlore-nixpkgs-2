From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smpeg2: add "dev" and "man" outputs
Date: Wed, 21 Sep 2022 20:39:24 +0000
Message-ID: <191778.rc976965548@nixpkgs.nixlore.dev>
In-Reply-To: <191778.rc975953601@nixpkgs.nixlore.dev>
References: <191778@nixpkgs.nixlore.dev> <191778.rc975953601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191778#discussion_r976965548
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/smpeg2/default.nix b/pkgs/development/libraries/smpeg2/default.nix
> @@ -24,12 +24,16 @@ stdenv.mkDerivation rec {
> [...]
>    preConfigure = ''
>      sh autogen.sh
>    '';
>  
>    postInstall = ''
> -    wrapProgram $out/bin/smpeg2-config \
> +    mkdir -p $dev/bin
> +    mv $out/bin/smpeg2-config $dev/bin/smpeg2-config

That's a nice helper! TIL. Used it as is.
