From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsctools: 1.6.0 -> 1.6.2
Date: Wed, 01 Feb 2023 23:34:16 +0000
Message-ID: <213505.rc1093851016@nixpkgs.nixlore.dev>
In-Reply-To: <213505.patch.0daf3608fc50@nixpkgs.nixlore.dev>
References: <213505@nixpkgs.nixlore.dev> <213505.patch.0daf3608fc50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213505#discussion_r1093851016
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pcsctools/default.nix b/pkgs/tools/security/pcsctools/default.nix
> @@ -13,20 +14,26 @@
> [...]
>    postPatch = ''
>      substituteInPlace ATR_analysis \
>        --replace /usr/local/pcsc /etc/pcsc \
>        --replace /usr/share/pcsc $out/share/pcsc
>    '';
>  
> -  buildInputs = [ dbus perlPackages.perl pcsclite ]
> +  buildInputs = [ autoreconfHook dbus perlPackages.perl pcsclite ]

`autoreconfHook` shall be in `nativeBuildInputs`
