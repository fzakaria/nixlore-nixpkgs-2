From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{firewall, nat}: add a nftables based implementation
Date: Thu, 22 Dec 2022 21:21:03 +0000
Message-ID: <203011.rc1055859354@nixpkgs.nixlore.dev>
In-Reply-To: <203011.patch.a43c7b2a70da@nixpkgs.nixlore.dev>
References: <203011@nixpkgs.nixlore.dev> <203011.patch.a43c7b2a70da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203011#discussion_r1055859354
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/firewall.nix b/nixos/tests/firewall.nix
> @@ -1,7 +1,7 @@
>  # Test the firewall module.
>  
> -import ./make-test-python.nix ( { pkgs, ... } : {
> -  name = "firewall";
> +import ./make-test-python.nix ( { pkgs, nftables, ... } : {
> +  name = "firewall" + pkgs.lib.optionalString nftables "-nftables";
>    meta = with pkgs.lib.maintainers; {
>      maintainers = [ eelco ];

Can you add yourself as a maintainer for the test? If not, please add me.
