From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmfakecloud: expose serviceDataDir option
Date: Sat, 20 Aug 2022 10:39:08 +0000
Message-ID: <187339.rc950680858@nixpkgs.nixlore.dev>
In-Reply-To: <187339.rc950183435@nixpkgs.nixlore.dev>
References: <187339@nixpkgs.nixlore.dev> <187339.rc950183435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187339#discussion_r950680858
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rmfakecloud.nix b/nixos/modules/services/misc/rmfakecloud.nix
> @@ -136,8 +143,8 @@ in {
>          RestrictRealtime = true;
>          RestrictSUIDSGID = true;
>          SystemCallArchitectures = "native";
> -        WorkingDirectory = serviceDataDir;
> -        StateDirectory = baseNameOf serviceDataDir;
> +        WorkingDirectory = cfg.serviceDataDir;
> +        StateDirectory = baseNameOf cfg.serviceDataDir;

@aanderse Right, thanks for the review and post! I had originally tested this with another subdirectory in /var/lib, but ran into this when i tried to use another path. Marked the PR as a draft, but then thought that it's better than the status quo. But we should probably find a better solution before merge.
