From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Sat, 05 Sep 2020 18:10:46 +0000
Message-ID: <91121.rc483974453@nixpkgs.nixlore.dev>
In-Reply-To: <91121.patch.34b5c5c1a408@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev> <91121.patch.34b5c5c1a408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#discussion_r483974453
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme.nix b/nixos/tests/acme.nix
> @@ -60,7 +60,7 @@ in import ./make-test-python.nix ({ lib, ... }: {
>        networking.firewall.allowedTCPPorts = [ 80 443 ];
>  
>        # OpenSSL will be used for more thorough certificate validation
> -      environment.systemPackages = [ pkgs.openssl ];
> +      environment.systemPackages = [ pkgs.openssl pkgs.coreutils ];

`coreutils` is already in systemPackages by default, duplicating it here should (hopefully!?) not be necessary
