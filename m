From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-vscode-marketplace, nix-prefetch-openvsx: init at 0.1.0
Date: Mon, 28 Mar 2022 11:57:07 +0000
Message-ID: <161369.rc836347839@nixpkgs.nixlore.dev>
In-Reply-To: <161369.r923029990@nixpkgs.nixlore.dev>
References: <161369@nixpkgs.nixlore.dev> <161369.r923029990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161369#discussion_r836347839
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-registries/openvsx/nix-prefetch-openvsx/default.nix b/pkgs/misc/vscode-registries/openvsx/nix-prefetch-openvsx/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  src = lib.cleanSourceWith {
> +    src = ./.;
> +    filter = name: type:
> +      lib.cleanSourceFilter name type
> +      && ! lib.hasSuffix ".nix" name
> +      && name != "flake.lock";
> +  };

This can be replaced with the one file we need.
