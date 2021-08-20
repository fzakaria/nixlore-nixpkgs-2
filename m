From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-runner: 2.279.0 -> 2.280.1
Date: Fri, 20 Aug 2021 11:13:44 +0000
Message-ID: <133698.rc692865995@nixpkgs.nixlore.dev>
In-Reply-To: <133698.rc688235657@nixpkgs.nixlore.dev>
References: <133698@nixpkgs.nixlore.dev> <133698.rc688235657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133698#discussion_r692865995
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

Not necessarily. You might be using the runner without the checkout action—I just don't think this is a common use case. If we leave those packages out, everybody else has to figure out the packages required to use the checkout action themselves. I'd definitively keep them.
