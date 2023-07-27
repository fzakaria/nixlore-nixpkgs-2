From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Thu, 27 Jul 2023 17:46:22 +0000
Message-ID: <177272.rc1276622602@nixpkgs.nixlore.dev>
In-Reply-To: <177272.rc1270735097@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.rc1270735097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r1276622602
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -151,12 +235,39 @@ in {
> [...]
> +      {
> +        kind = "maintainerless";
> +        handler = "ignore";
> +      }
> +      # Wildcard for everything else
> +      {
> +        handler = "ignore";
> +      }

The current idea is to have everything merged into a list, since it will take the highest severity handler if multiple apply this should be a no-op.
