From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: add option "patterns"
Date: Sat, 10 Dec 2022 14:49:52 +0000
Message-ID: <205479.rc1045094467@nixpkgs.nixlore.dev>
In-Reply-To: <205479.patch.cb4547a433df@nixpkgs.nixlore.dev>
References: <205479@nixpkgs.nixlore.dev> <205479.patch.cb4547a433df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205479#discussion_r1045094467
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -13,6 +13,10 @@ let
>      # Write each exclude pattern to a new line
>      pkgs.writeText "excludefile" (concatStringsSep "\n" cfg.exclude);
>  
> +  mkPatternsFile = cfg:
> +    # Write each pattern to a new line
> +    pkgs.writeText "patternsfile" (concatStringsSep "\n" cfg.patterns);

```suggestion
    pkgs.writeText "excludefile" (concatMapStrings (s: s + "\n") cfg.exclude);

  mkPatternsFile = cfg:
    # Write each pattern to a new line
    pkgs.writeText "patternsfile" (concatMapStrings (s: s + "\n") cfg.patterns);
```
