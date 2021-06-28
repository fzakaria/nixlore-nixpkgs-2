From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odin: init at 0.13.0
Date: Mon, 28 Jun 2021 09:31:04 +0000
Message-ID: <128103.rc659629228@nixpkgs.nixlore.dev>
In-Reply-To: <128103.rc659189786@nixpkgs.nixlore.dev>
References: <128103@nixpkgs.nixlore.dev> <128103.rc659189786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128103#discussion_r659629228
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/odin/default.nix b/pkgs/development/compilers/odin/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +, makeWrapper
> +}:
> +
> +let
> +  inherit (llvmPackages) stdenv;
> +
> +  # Don't forget to change this when updating.
> +  gitSha1 = "31989c9";

`odin version` outputs `<version>-<GIT_SHA>`. It would make no sense to set `GIT_SHA` to the version.
Do you a have a way to get the sha without `leaveDotGit`?
