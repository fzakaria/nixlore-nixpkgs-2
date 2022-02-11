From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] logrotate service enhancements
Date: Fri, 11 Feb 2022 11:49:21 +0000
Message-ID: <159187.rc804579068@nixpkgs.nixlore.dev>
In-Reply-To: <159187.rc804573838@nixpkgs.nixlore.dev>
References: <159187@nixpkgs.nixlore.dev> <159187.rc804573838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159187#discussion_r804579068
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -1212,6 +1212,23 @@ in
>      boot.kernel.sysctl."kernel.pid_max" = mkIf pkgs.stdenv.is64bit (lib.mkDefault 4194304);
>  
>      boot.kernelParams = optional (!cfg.enableUnifiedCgroupHierarchy) "systemd.unified_cgroup_hierarchy=0";
> +
> +    services.logrotate.paths = {
> +      "/var/log/btmp" = {

Replying here for the name-as-path or separate-path as I can't split the other conversation:
I think it's better to use path directly as the name as there's only one canonical way of doing it for single files, so it's easier to override. I'm thinking of it like environment.etc.
For wildcards it's arguable as there would be many ways of doing it, I'm not averse to naming it nginx and setting the paths separately. I'll only update nginx for now, `services.logrotate.paths."/var/log/btmp"` and wtmp already existed and some people might already be using them (although it's not in any release yet, so if you feel strongly about it there's still time to rename it)
