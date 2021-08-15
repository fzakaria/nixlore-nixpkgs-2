From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-runner: 2.279.0 -> 2.280.1
Date: Sun, 15 Aug 2021 07:17:47 +0000
Message-ID: <133698.rc689043700@nixpkgs.nixlore.dev>
In-Reply-To: <133698.rc688235657@nixpkgs.nixlore.dev>
References: <133698@nixpkgs.nixlore.dev> <133698.rc688235657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133698#discussion_r689043700
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/github-runner.nix b/nixos/modules/services/continuous-integration/github-runner.nix
> @@ -120,13 +120,7 @@ in
> [...]
> -      path = (with pkgs; [
> -        bash
> -        coreutils
> -        git
> -        gnutar
> -        gzip
> -      ]) ++ [
> +      path = [

While those packages are not strictly necessary to run the GitHub Actions Runner, they are the bare minimum for the [checkout action](https://github.com/actions/checkout).
