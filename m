From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: honor dbusSupport
Date: Sun, 06 Mar 2022 03:40:52 +0000
Message-ID: <160974.rc820175322@nixpkgs.nixlore.dev>
In-Reply-To: <160974.patch.f9a2402ab00b@nixpkgs.nixlore.dev>
References: <160974@nixpkgs.nixlore.dev> <160974.patch.f9a2402ab00b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160974#discussion_r820175322
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dnsmasq/default.nix b/pkgs/tools/networking/dnsmasq/default.nix
> @@ -1,13 +1,17 @@
> -{ lib, stdenv, fetchurl, pkg-config, dbus, nettle, fetchpatch
> -, libidn, libnetfilter_conntrack, buildPackages }:
> +{ lib, stdenv, fetchurl, pkg-config, nettle, fetchpatch
> +, libidn, libnetfilter_conntrack, buildPackages
> +, dbusSupport ? true

To have the exact some behaviour, this should default to `stdenv.isLinux`.

```suggestion
, dbusSupport ? stdenv.isLinux
```
