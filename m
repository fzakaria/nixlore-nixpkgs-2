From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Patches for nix-daemon individual build machines
Date: Wed, 01 Dec 2021 19:33:18 +0000
Message-ID: <148165.rc760509973@nixpkgs.nixlore.dev>
In-Reply-To: <148165.patch.a2d73cf10367@nixpkgs.nixlore.dev>
References: <148165@nixpkgs.nixlore.dev> <148165.patch.a2d73cf10367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148165#discussion_r760509973
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -560,15 +560,17 @@ in
> [...]
>        { enable = cfg.buildMachines != [];
>          text =
> -          concatMapStrings (machine:
> -            "${if machine.sshUser != null then "${machine.sshUser}@" else ""}${machine.hostName} "
> -            + (if machine.system != null then machine.system else concatStringsSep "," machine.systems)
> -            + " ${if machine.sshKey != null then machine.sshKey else "-"} ${toString machine.maxJobs} "
> +          concatMapStrings (machine: let
> +            concatComma = lst: concatStringsSep "," lst;

```suggestion
            concatComma = concatStringsSep ",";
```

Because what's an L.S.T.?
