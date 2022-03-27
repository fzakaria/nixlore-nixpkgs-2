From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect: 8.10 -> 8.20, unstable-2021-05-05 -> 2022-03-14, cleanup, add myself as maintainer
Date: Sun, 27 Mar 2022 16:08:40 +0000
Message-ID: <165846.rc835929215@nixpkgs.nixlore.dev>
In-Reply-To: <165846.rc835927805@nixpkgs.nixlore.dev>
References: <165846@nixpkgs.nixlore.dev> <165846.rc835927805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165846#discussion_r835929215
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10976,23 +10976,13 @@ with pkgs;
> [...]
> -  };
> +  inherit (openconnectPackages) openconnect openconnect_unstable openconnect_openssl;
>  
> -  openconnect_gnutls = callPackage ../tools/networking/openconnect {
> -    inherit (darwin.apple_sdk.frameworks) PCSC;
> -    openssl = null;
> -  };
> +  openconnect_head = openconnect_unstable;

You're right, they are probably not needed anymore. I've converted them to `throw`s.
