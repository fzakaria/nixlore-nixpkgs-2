From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: set LimitNOFILE to 1Mi
Date: Mon, 06 Jun 2022 22:19:06 +0000
Message-ID: <176558.rc890613072@nixpkgs.nixlore.dev>
In-Reply-To: <176558.rc890229935@nixpkgs.nixlore.dev>
References: <176558@nixpkgs.nixlore.dev> <176558.rc890229935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176558#discussion_r890613072
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -734,7 +734,7 @@ in
>              CPUSchedulingPolicy = cfg.daemonCPUSchedPolicy;
>              IOSchedulingClass = cfg.daemonIOSchedClass;
>              IOSchedulingPriority = cfg.daemonIOSchedPriority;
> -            LimitNOFILE = 4096;
> +            LimitNOFILE = "infinity";

Seems like a good pick @Artturin 

![one million fds](https://user-images.githubusercontent.com/496447/172258197-9e2670a1-5d04-4886-93c0-0ca4ec2dfe19.gif)

My system is at 50K right now, so this is probably in the ok ballpark. We can wiggle it around if we learn more.
