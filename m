From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] undistract-me: init at unstable-2020-08-09
Date: Tue, 27 Apr 2021 20:42:56 +0000
Message-ID: <120800.rc621585984@nixpkgs.nixlore.dev>
In-Reply-To: <120800.patch.62a78fc36134@nixpkgs.nixlore.dev>
References: <120800@nixpkgs.nixlore.dev> <120800.patch.62a78fc36134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120800#discussion_r621585984
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/bash/bash.nix b/nixos/modules/programs/bash/bash.nix
> @@ -123,20 +129,24 @@ in
> [...]
> -      enableCompletion = mkOption {
> -        default = true;
> -        description = ''
> -          Enable Bash completion for all interactive bash shells.
> -        '';
> -        type = types.bool;
> -      };
> +      enableCompletion = mkEnableOption "Bash completion for all interactive bash shells";

This was default `true`, so you are going to have to something like:

```suggestion
      enableCompletion = mkEnableOption "Bash completion for all interactive bash shells" // {
        default = true;
      };
```

to preserve backwards compatibility
