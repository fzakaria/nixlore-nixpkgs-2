From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapper: change timer wantedBy to timers.target & add snapshotOnBoot
Date: Thu, 16 Sep 2021 18:13:49 +0000
Message-ID: <136925.rc710362420@nixpkgs.nixlore.dev>
In-Reply-To: <136925.patch.7001a46766ee@nixpkgs.nixlore.dev>
References: <136925@nixpkgs.nixlore.dev> <136925.patch.7001a46766ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136925#discussion_r710362420
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
> @@ -155,10 +158,20 @@ in
>      systemd.timers.snapper-cleanup = {
>        description = "Cleanup of Snapper Snapshots";
>        inherit documentation;
> -      wantedBy = [ "basic.target" ];
> +      wantedBy = [ "timers.target" ];
> +      requires = [ "fs.target" ];

```suggestion
      requires = [ "local-fs.target" ];
```
