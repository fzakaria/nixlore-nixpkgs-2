From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/_6tunnel: init
Date: Thu, 06 May 2021 18:48:58 +0000
Message-ID: <121895.rc627682910@nixpkgs.nixlore.dev>
In-Reply-To: <121895.rc627642202@nixpkgs.nixlore.dev>
References: <121895@nixpkgs.nixlore.dev> <121895.rc627642202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121895#discussion_r627682910
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/6tunnel.nix b/nixos/tests/6tunnel.nix
> @@ -0,0 +1,41 @@
> +import ./make-test-python.nix ({ pkgs, lib, ... } : {
> +  name = "6tunnel";
> +  meta.maintainers = with pkgs.lib.maintainers; [ ymarkus ];
> +
> +  nodes = {
> +
> +    client = { ... }: {
> +      networking.enableIPv6 = false;

I tried doing a test like this:
```
client (IPv4 only) -> webhost (IPv6 only) fails
client -> tunnel (both) -> webhost succeeds
```
but I couldn't make it work.
