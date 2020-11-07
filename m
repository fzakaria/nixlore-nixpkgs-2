From: "lightdiscord" <lightdiscord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-bridge: 1.2.3-1 -> 1.5.0
Date: Sat, 07 Nov 2020 10:11:23 +0000
Message-ID: <103037.rc519161080@nixpkgs.nixlore.dev>
In-Reply-To: <103037.rc519024066@nixpkgs.nixlore.dev>
References: <103037@nixpkgs.nixlore.dev> <103037.rc519024066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103037#discussion_r519161080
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

Hmm. Are you sure about that ? I don't see why it does not use it. `protonmail-bridge` is called using `callPackage` inside `all-packages.nix` so it should have access to `pkgconfig` (which there is the same as `pkg-config`).

If there's something I'm not seeing here, can you explain it to me ?

EDIT: I tried to use `pkg-config` instead of `pkgconfig` and both produce the same hash. So I don't know what are the differences.
