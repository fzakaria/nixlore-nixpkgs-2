From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btrfs-assistant: init at 1.8
Date: Wed, 09 Aug 2023 23:01:05 +0000
Message-ID: <245930.rc1289337958@nixpkgs.nixlore.dev>
In-Reply-To: <245930.rc1289331992@nixpkgs.nixlore.dev>
References: <245930@nixpkgs.nixlore.dev> <245930.rc1289331992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245930#discussion_r1289337958
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/btrfs-assistant/default.nix b/pkgs/tools/misc/btrfs-assistant/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    cmake
> +    git
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    btrfs-progs
> +    btrfs-snap

Well, snapper is just a utility that creates timers and a service daemon that helps manage Btrfs snapshots. Btrfs-snap I believe is the actual mechanism for Btrfs to create the snapshot. I'll have to check more later when I get home to confirm. This is just off memory. 

EDIT: So I dont even think we need btrfs-snap, at all.. I think the commands we use in the application are all just btrfs-progs based. I'll just remove that dependency.
