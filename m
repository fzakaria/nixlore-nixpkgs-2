From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Sat, 05 Sep 2020 21:53:31 +0000
Message-ID: <91121.rc483993248@nixpkgs.nixlore.dev>
In-Reply-To: <91121.rc483974453@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev> <91121.rc483974453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#discussion_r483993248
X-GitHub-Login: m1cr0man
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

Huh! Yeah that worked. Will remove.
