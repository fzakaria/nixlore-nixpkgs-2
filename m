From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] undistract-me: init at unstable-2020-08-09
Date: Tue, 27 Apr 2021 02:48:28 +0000
Message-ID: <120800.rc620810294@nixpkgs.nixlore.dev>
In-Reply-To: <120800.patch.62a78fc36134@nixpkgs.nixlore.dev>
References: <120800@nixpkgs.nixlore.dev> <120800.patch.62a78fc36134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120800#discussion_r620810294
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/bash/bash.nix b/nixos/modules/programs/bash/bash.nix
> @@ -139,6 +145,34 @@ in
> [...]
> +
> +        enable = mkOption {
> +          default = false;
> +          description = ''
> +            Enable notifications when long-running terminal commands complete.
> +          '';
> +          type = types.bool;
> +        };

Maybe use `mkEnableOption`?

```suggestion
        enable = mkEnableOption
          "notifications when long-running terminal commands complete";
```
