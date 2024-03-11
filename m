From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vsmartcard-vpcd, vsmartcard-pcsc-relay: init at 0.9-unstable-2025-01-25, nixos/vsmartcard-vpcd: init
Date: Mon, 11 Mar 2024 11:09:48 +0000
Message-ID: <194957.rc1519545601@nixpkgs.nixlore.dev>
In-Reply-To: <194957@nixpkgs.nixlore.dev>
References: <194957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194957#discussion_r1519545601
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14443,6 +14443,14 @@ with pkgs;
> [...]
> +  vsmartcard-vpcd = callPackage ../by-name/vs/vsmartcard-vpcd/package.nix {
> +    inherit (darwin.apple_sdk.frameworks) PCSC;
> +  };
> +
> +  vsmartcard-pcsc-relay = callPackage ../by-name/vs/vsmartcard-pcsc-relay/package.nix {
> +    inherit (darwin.apple_sdk.frameworks) PCSC;
> +  };
> +

We can avoid this entry by using darwin as an input which is preferable anyway
