From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openfortivpn: fix on darwin
Date: Wed, 16 Feb 2022 11:59:26 +0000
Message-ID: <142854.rc807864581@nixpkgs.nixlore.dev>
In-Reply-To: <142854.patch.d087b87ace5e@nixpkgs.nixlore.dev>
References: <142854@nixpkgs.nixlore.dev> <142854.patch.d087b87ace5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142854#discussion_r807864581
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openfortivpn/default.nix b/pkgs/tools/networking/openfortivpn/default.nix
> @@ -1,11 +1,11 @@
>  { stdenv, lib, fetchFromGitHub, autoreconfHook, pkg-config
> -, openssl, ppp
> -, systemd ? null }:
> +, openssl
> +, ppp
> +, systemd
> +, withSystemd = stdenv.isLinux;
> +, withPpp = stdenv.isLinux;

```suggestion
, withSystemd ? stdenv.isLinux
, withPpp ? stdenv.isLinux
```
total derp of me
