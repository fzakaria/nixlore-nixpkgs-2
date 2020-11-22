From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Sun, 22 Nov 2020 20:50:38 +0000
Message-ID: <89572.rc528402504@nixpkgs.nixlore.dev>
In-Reply-To: <89572.rc528355145@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.rc528355145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r528402504
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/unbound.nix b/nixos/tests/unbound.nix
> @@ -58,13 +58,16 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
> [...]
> -              local-data: "example.local. IN AAAA abcd::eeff"
> -          '';
> +          settings = {
> +            server = {
> +              interface = [ "192.168.0.1" "fd21::1" "::1" "127.0.0.1" ];
> +              access-control = [ "192.168.0.0/24 allow" "fd21::/64 allow" "::1 allow" "127.0.0.0/8 allow" ];
> +              local-data = [
> +                ''"example.local. IN A 1.2.3.4"''

Yeah, but it's the only way to make it work. There is an example of that in the options though.
