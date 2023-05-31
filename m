From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gitlab: 15.11.6 -> 16.0.1
Date: Wed, 31 May 2023 19:19:51 +0000
Message-ID: <233904.rc1212200383@nixpkgs.nixlore.dev>
In-Reply-To: <233904.patch.cf438db07aca@nixpkgs.nixlore.dev>
References: <233904@nixpkgs.nixlore.dev> <233904.patch.cf438db07aca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233904#discussion_r1212200383
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -1070,6 +1081,13 @@ in {
>    };
>  
>    config = mkIf cfg.enable {
> +    warnings = [
> +      (mkIf
> +        (versionAtLeast (getVersion cfg.packages.gitlab) "16.0.0" && cfg.registry.package == pkgs.docker-distribution)

This warning should only be shown if the container registry is enabled.
