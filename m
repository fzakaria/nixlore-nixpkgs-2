From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: set LimitNOFILE to 1Mi
Date: Mon, 06 Jun 2022 15:42:25 +0000
Message-ID: <176558.rc890283930@nixpkgs.nixlore.dev>
In-Reply-To: <176558.rc890229935@nixpkgs.nixlore.dev>
References: <176558@nixpkgs.nixlore.dev> <176558.rc890229935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176558#discussion_r890283930
X-GitHub-Login: vcunat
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

I don't know how realistic it is... do we limit RAM usage, etc?  How do you choose a number that's high enough not to cause issues and low enough not to DoS?

EDIT: but certainly, rather increase to some other arbitrary number than keep on 4096.
