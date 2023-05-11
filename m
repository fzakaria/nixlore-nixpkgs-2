From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.gitlab: Use module system based runner
Date: Thu, 11 May 2023 12:30:28 +0000
Message-ID: <231246.rc1191104932@nixpkgs.nixlore.dev>
In-Reply-To: <231246.patch.8b2d1e455452@nixpkgs.nixlore.dev>
References: <231246@nixpkgs.nixlore.dev> <231246.patch.8b2d1e455452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231246#discussion_r1191104932
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitlab.nix b/nixos/tests/gitlab.nix
> @@ -6,7 +6,7 @@
>  # - Creating Merge Requests and merging them
>  # - Opening and closing issues.
>  # - Downloading repository archives as tar.gz and tar.bz2
> -import ./make-test-python.nix ({ pkgs, lib, ... }:
> +{ pkgs, lib, ... }:

```suggestion
# Run with
# [nixpkgs]$ nix-build -A nixosTests.gitlab

{ pkgs, lib, ... }:
```
`nix-build <file>` is not possible anymore, so this helps both newcomers and old hands.
It's documented in the manual, but that's far away.
