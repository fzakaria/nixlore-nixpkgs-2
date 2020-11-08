From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-bridge: 1.2.3-1 -> 1.5.0
Date: Sun, 08 Nov 2020 01:15:01 +0000
Message-ID: <103037.rc519241781@nixpkgs.nixlore.dev>
In-Reply-To: <103037.rc519024066@nixpkgs.nixlore.dev>
References: <103037@nixpkgs.nixlore.dev> <103037.rc519024066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103037#discussion_r519241781
X-GitHub-Login: SuperSandro2000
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

pkgconfig relies in the alias which may be removed in the future and you should avoid relying on it.
