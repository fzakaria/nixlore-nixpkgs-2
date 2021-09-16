From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapper: change timer wantedBy to timers.target & add snapshotOnBoot
Date: Thu, 16 Sep 2021 18:11:44 +0000
Message-ID: <136925.rc710361006@nixpkgs.nixlore.dev>
In-Reply-To: <136925.patch.7001a46766ee@nixpkgs.nixlore.dev>
References: <136925@nixpkgs.nixlore.dev> <136925.patch.7001a46766ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136925#discussion_r710361006
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
> @@ -136,14 +144,9 @@ in
>      systemd.services.snapper-timeline = {
>        description = "Timeline of Snapper Snapshots";
>        inherit documentation;
> +      requires = [ "fs.target" ];

```suggestion
      requires = [ "local-fs.target" ];
```
