From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] undistract-me: init at unstable-2020-08-09
Date: Tue, 27 Apr 2021 02:51:04 +0000
Message-ID: <120800.rc620811192@nixpkgs.nixlore.dev>
In-Reply-To: <120800.patch.62a78fc36134@nixpkgs.nixlore.dev>
References: <120800@nixpkgs.nixlore.dev> <120800.patch.62a78fc36134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120800#discussion_r620811192
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/bash/bash.nix b/nixos/modules/programs/bash/bash.nix
> @@ -139,6 +145,34 @@ in
> [...]
> +
> +        playSound = mkOption {
> +          default = false;
> +          description = ''
> +            Play notification sound when long-running terminal commands complete.
> +          '';
> +          type = types.bool;
> +        };

I think you can use `mkEnableOption` here, too:

```suggestion
        playSound = mkEnableOption
          "notification sounds when long-running terminal commands complete.";
```
