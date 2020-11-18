From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] firefox: 82.0.3 -> 83.0, firefox-esr: 78.4.1esr -> 78.5.0esr, nss: 3.56 -> 3.58, cacert refactor
Date: Wed, 18 Nov 2020 20:21:15 +0000
Message-ID: <104176.rc526395614@nixpkgs.nixlore.dev>
In-Reply-To: <104176.rc526175150@nixpkgs.nixlore.dev>
References: <104176@nixpkgs.nixlore.dev> <104176.rc526175150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104176#discussion_r526395614
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -165,14 +192,14 @@ buildStdenv.mkDerivation ({
> [...]
>    ];
>  
>    MACH_USE_SYSTEM_PYTHON = "1";
>  
>    postPatch = ''
>      rm -rf obj-x86_64-pc-linux-gnu
> -  '' + lib.optionalString pipewireSupport ''
> +  '' + lib.optionalString (pipewireSupport && lib.versionOlder ffversion "83") ''

Doesn't work with Firefox 83.0 unfortunately. When trying to share my screen I only see "Use operating system settings". I see no reaction in the pipewire unit.
