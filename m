From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZFS: expand on boot
Date: Tue, 24 Aug 2021 18:23:22 +0000
Message-ID: <135568.rc695095845@nixpkgs.nixlore.dev>
In-Reply-To: <135568.patch.4bb4bcc30c7f@nixpkgs.nixlore.dev>
References: <135568@nixpkgs.nixlore.dev> <135568.patch.4bb4bcc30c7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135568#discussion_r695095845
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -609,6 +620,90 @@ in
> [...]
> +            then "$(:)" # Produces zero iterations
> +            else lib.escapeShellArgs cfgExpandOnBoot;
> +        in
> +        {
> +          description = "Expand specified ZFS pools";
> +          wantedBy = [ "default.target" ];
> +          after = [ "zfs.target" ];
> +          enable = cfgExpandOnBoot != false;

Same here
```suggestion
```
