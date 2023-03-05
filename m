From: "mutantmell" <mutantmell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard add endpointFile option
Date: Sun, 05 Mar 2023 06:02:08 +0000
Message-ID: <219618.rc1125603347@nixpkgs.nixlore.dev>
In-Reply-To: <219618.rc1125602295@nixpkgs.nixlore.dev>
References: <219618@nixpkgs.nixlore.dev> <219618.rc1125602295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219618#discussion_r1125603347
X-GitHub-Login: mutantmell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/wireguard/file-config.nix b/nixos/tests/wireguard/file-config.nix
> @@ -0,0 +1,78 @@
> [...]
> +      peer1 = peer {
> +        ip4 = "192.168.0.2";
> +        ip6 = "fd00::2";
> +        extraConfig = {
> +          boot = lib.mkIf (kernelPackages != null) { inherit kernelPackages; };
> +          environment.etc."wireguard/private".text =
> +            wg-snakeoil-keys.peer1.privateKey;
> +          environment.etc."wireguard/endpoint".text =

I could modify the existing test to have peer0 specify peer1's ipv6 endpoint, would that suffice, or is that too much in a single test?
