From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s: enable enableUnifiedCgroupHierarchy
Date: Sat, 05 Mar 2022 19:26:02 +0000
Message-ID: <162866.rc820139632@nixpkgs.nixlore.dev>
In-Reply-To: <162866.rc820089467@nixpkgs.nixlore.dev>
References: <162866@nixpkgs.nixlore.dev> <162866.rc820089467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162866#discussion_r820139632
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -121,6 +121,10 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - `services.kubernetes.scheduler.{port,address}` now set `--secure-port` and `--bind-address` instead of `--port` and `--address`, since the former have been deprecated and are no longer functional in kubernetes>=1.23. Ensure that you are not relying on the insecure behaviour before upgrading.
>  
> +- `services.k3s.enable` no longer implies `systemd.enableUnifiedCgroupHierarchy`, and will default to the 'systemd' cgroup driver when using `services.k3s.docker = true`.
> +  This change may require a reboot to take effect, and k3s may not be able to run if the boot cgroup heirarchy does not match its configuration.

Thanks, fixed that typo, and turned on spellcheck to verify the rest of the release note didn't have obvious typos.
