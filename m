From: "lightdiscord" <lightdiscord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-bridge: 1.2.3-1 -> 1.5.0
Date: Sun, 08 Nov 2020 12:31:16 +0000
Message-ID: <103037.rc519382847@nixpkgs.nixlore.dev>
In-Reply-To: <103037.rc519024066@nixpkgs.nixlore.dev>
References: <103037@nixpkgs.nixlore.dev> <103037.rc519024066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103037#discussion_r519382847
X-GitHub-Login: lightdiscord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonmail-bridge/default.nix b/pkgs/applications/networking/protonmail-bridge/default.nix
> @@ -1,73 +1,43 @@
> [...]
>  
> -  sourceRoot = ".";
> +  vendorSha256 = "sha256-goaMQ4wmUoc/TLsIxmwH9C2VtKsnuwRmAs9C1sGosk0=";
>  
> -  unpackCmd = ''
> -    ar p "$src" data.tar.xz | tar xJ
> -  '';
> +  nativeBuildInputs = [ pkgconfig ];

Ok, I asked on the unofficial Nix/NixOS Discord for more informations and they told me that `pkg-config` is the preferred way. I also see a lot of pull requests with requests to change `pkgconfig` to `pkg-config` so I'll assume that it is actually the preferred way.

EDIT: It may be nice to mark `pkgconfig` as deprecated to avoid confusion ?
