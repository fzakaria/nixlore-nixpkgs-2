From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/doas: add options for sudo shim
Date: Fri, 12 May 2023 13:43:23 +0000
Message-ID: <228387.rc1192397568@nixpkgs.nixlore.dev>
In-Reply-To: <228387.patch.eb2b42aea55f@nixpkgs.nixlore.dev>
References: <228387@nixpkgs.nixlore.dev> <228387.patch.eb2b42aea55f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228387#discussion_r1192397568
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/doas.nix b/nixos/modules/security/doas.nix
> @@ -236,57 +245,67 @@ in
> [...]
> -    security.pam.services.doas = {
> -      allowNullPassword = true;
> -      sshAgentAuth = true;
> -    };
> -
> -    environment.etc."doas.conf" = {
> -      source = pkgs.runCommand "doas-conf"
> +  config = mkMerge [

We cannot mkMerge config as it easily creates infinite recursions. Please write the attr out twice or nest the conditions.
