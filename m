From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init: devshell for hands-on onboarding
Date: Wed, 21 Apr 2021 15:00:51 +0000
Message-ID: <119966.rc617631608@nixpkgs.nixlore.dev>
In-Reply-To: <119966.patch.4c244841ff0d@nixpkgs.nixlore.dev>
References: <119966@nixpkgs.nixlore.dev> <119966.patch.4c244841ff0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119966#discussion_r617631608
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/shell.nix b/shell.nix
> @@ -0,0 +1,17 @@
> +{ system ? builtins.currentSystem }:
> +let
> +  # nixpkgs / devshell is only used for development. Don't add it to the flake.lock.
> +  devshellGitRev = "709fe4d04a9101c9d224ad83f73416dce71baf21";
> +
> +  nixpkgsSrc = ./.;
> +
> +  devshellSrc = fetchTarball {

Flakes shouldn't use `builtins.{fetchTarball,fetchGit,...}. This may even become impossible in the future. Dependencies should be expressed at the flake level so they can be queried and updated in a uniform way.
