From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] logrotate service enhancements
Date: Sat, 12 Feb 2022 12:44:31 +0000
Message-ID: <159187.rc805157541@nixpkgs.nixlore.dev>
In-Reply-To: <159187.rc804573838@nixpkgs.nixlore.dev>
References: <159187@nixpkgs.nixlore.dev> <159187.rc804573838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159187#discussion_r805157541
X-GitHub-Login: aanderse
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

I have a preference to use an application name instead of the path because the path can be anything, including a multi line string. This can be painful for users to customize or disable.

Since `wtmp` is a single file I think it is reasonable to keep the name the same as the path.

So the way you have it at this point seems perfect to me 👍
