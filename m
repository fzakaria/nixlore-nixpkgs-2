From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Wed, 26 Jul 2023 19:38:47 +0000
Message-ID: <177272.rc1275408912@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r1275408912
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -117,28 +124,105 @@ let
> [...]
> -        or removed without prior notice.
> -      '';
> -    };
> -
>      checkMeta = mkOption {
>        type = types.bool;
> -      default = false;
> +      default = true;

I don't remember the RFC saying that meta would be checked by default. This seems to cause a considerable increase in resource usage: https://github.com/NixOS/nixpkgs/pull/177272/checks?check_run_id=15236964430 (8.50% increase in memory usage), which I don't think we can justify
