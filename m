From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.14.6 -> 1.18.1
Date: Tue, 30 Nov 2021 15:35:56 +0000
Message-ID: <141148.rc759401057@nixpkgs.nixlore.dev>
In-Reply-To: <141148.patch.42a7e36904ba@nixpkgs.nixlore.dev>
References: <141148@nixpkgs.nixlore.dev> <141148.patch.42a7e36904ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141148#discussion_r759401057
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
> @@ -1,21 +1,21 @@
> -{ lib, stdenv, buildGoModule, fetchFromGitHub, makeWrapper, iptables, iproute2, procps }:
> +{ lib, stdenv, buildGo117Module, fetchFromGitHub, makeWrapper, iptables, iproute2, procps }:

Please, move it to top-level instead:
```
  tailscale = callPackage ../servers/tailscale {
    buildGoModule = buildGo117Module;
  };
```
