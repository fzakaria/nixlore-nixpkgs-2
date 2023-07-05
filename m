From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Wed, 05 Jul 2023 23:06:27 +0000
Message-ID: <241741.rc1253740103@nixpkgs.nixlore.dev>
In-Reply-To: <241741@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1253740103
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/zig-packages.nix b/pkgs/top-level/zig-packages.nix
> @@ -0,0 +1,10 @@
> +{ lib, pkgs, stdenv, newScope, zig, fetchFromGitHub, buildPackages }:
> +
> +lib.makeScope newScope (self:
> +  let callPackage = self.callPackage;
> +  in

```suggestion
  let 
    inherit (self) callPackage;
  in
```
