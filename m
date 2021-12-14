From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/podman: refactor tests
Date: Tue, 14 Dec 2021 10:58:55 +0000
Message-ID: <150498.rc768550483@nixpkgs.nixlore.dev>
In-Reply-To: <150498.patch.3e340f2b2f68@nixpkgs.nixlore.dev>
References: <150498@nixpkgs.nixlore.dev> <150498.patch.3e340f2b2f68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150498#discussion_r768550483
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/podman/base.nix b/nixos/tests/podman/base.nix
> @@ -0,0 +1,7 @@
> +{ system ? builtins.currentSystem, pkgs ? import ../../.. { inherit system; } }:
> +
> +{

A `recurseIntoAttrs` here has a good chance of fixing the behavior in ofborg.

```suggestion
pkgs.lib.recurseIntoAttrs {
```
