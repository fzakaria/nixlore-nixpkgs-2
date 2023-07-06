From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Thu, 06 Jul 2023 07:10:40 +0000
Message-ID: <201562.rc1254028167@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1055010347@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1055010347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1254028167
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
> @@ -0,0 +1,82 @@
> +{ pkgs }:
> +
> +with pkgs;
> +let
> +  buildStdenv = overrideCC stdenv llvmPackages.clangUseLLVM;

Since @jdbaldry tried but didn't succeed to use `clangStdenv`, i propose to go with the current implementation. Also, this is something we could improve in futures PRs (without any breaking changes).
