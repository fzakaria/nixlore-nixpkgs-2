From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] firefox: 82.0.3 -> 83.0, firefox-esr: 78.4.1esr -> 78.5.0esr, nss: 3.56 -> 3.58, cacert refactor
Date: Wed, 18 Nov 2020 15:25:50 +0000
Message-ID: <104176.rc526175150@nixpkgs.nixlore.dev>
In-Reply-To: <104176.patch.c1cfe8b84eda@nixpkgs.nixlore.dev>
References: <104176@nixpkgs.nixlore.dev> <104176.patch.c1cfe8b84eda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104176#discussion_r526175150
X-GitHub-Login: andir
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

@worldofpeace & @mweinelt can you also test pipewire on the esr build? If it didn't and does not work we can remove this section (and the entire old patch).
