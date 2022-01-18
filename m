From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monitor: 0.11.0 -> 0.12.0
Date: Tue, 18 Jan 2022 03:26:33 +0000
Message-ID: <155359.rc786391275@nixpkgs.nixlore.dev>
In-Reply-To: <155359.patch.d35021fc314f@nixpkgs.nixlore.dev>
References: <155359@nixpkgs.nixlore.dev> <155359.patch.d35021fc314f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155359#discussion_r786391275
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/monitor/default.nix b/pkgs/applications/system/monitor/default.nix
> @@ -53,8 +56,15 @@ stdenv.mkDerivation rec {
> [...]
>      sassc
>      udisks2
> +    libX11
> +    libXext
> +    libXNVCtrl
>    ];
>  
> +  NIX_LDFLAGS = "-lXext";

I consider this as a hack, maybe it will be nice to document why we do this.
