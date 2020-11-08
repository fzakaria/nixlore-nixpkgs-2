From: "lightdiscord" <lightdiscord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-bridge: 1.2.3-1 -> 1.5.0
Date: Sun, 08 Nov 2020 11:15:02 +0000
Message-ID: <103037.rc519355415@nixpkgs.nixlore.dev>
In-Reply-To: <103037.rc519024066@nixpkgs.nixlore.dev>
References: <103037@nixpkgs.nixlore.dev> <103037.rc519024066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103037#discussion_r519355415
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

It's fine to rely on an alias, we do that all the time. I didn't see any deprecation notice for `pkgconfig`. And even if in the future it is being removed we will get a treewide change so it's completely fine.

If you still believe it must be `pkg-config` instead of `pkgconfig`, I would like to receive a confirmation from a third-party (preference for a committer) or any precedent where the question was asked and the answer was decided.
