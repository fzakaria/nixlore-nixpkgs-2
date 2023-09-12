From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] der-ascii: init at unstable-2022-01-18
Date: Tue, 12 Sep 2023 20:00:40 +0000
Message-ID: <215137.rc1323500544@nixpkgs.nixlore.dev>
In-Reply-To: <215137.patch.d5f2be64d01c@nixpkgs.nixlore.dev>
References: <215137@nixpkgs.nixlore.dev> <215137.patch.d5f2be64d01c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215137#discussion_r1323500544
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/der-ascii/default.nix b/pkgs/tools/security/der-ascii/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +let
> +
> +pname = "der-ascii";
> +version = "0.1.0";
> +
> +in

There's no need to have this in the let block, it only breaks automatic updates.
```suggestion
```
You can use `buildGoModule rec {...` to reuse the `version`.
