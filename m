From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: add vilsol, telepresence2: 2.6.4 -> 2.15.1
Date: Wed, 13 Sep 2023 14:00:14 +0000
Message-ID: <254561.rc1324563596@nixpkgs.nixlore.dev>
In-Reply-To: <254561.patch.b79cb79b168d@nixpkgs.nixlore.dev>
References: <254561@nixpkgs.nixlore.dev> <254561.patch.b79cb79b168d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254561#discussion_r1324563596
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/telepresence2/default.nix b/pkgs/tools/networking/telepresence2/default.nix
> @@ -1,27 +1,51 @@
> -{ lib, buildGoModule, fetchFromGitHub, kubernetes-helm }:
> +{ lib
> +, pkgs

we don't pass pkgs for reasons. iirc mainly so that `.override` works properly.

just add `fuse` here and use it in `buildInputs`.
