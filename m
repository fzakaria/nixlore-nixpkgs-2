From: "sinavir" <sinavir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbox-agent: init at unstable-2023-03-19
Date: Sun, 07 Apr 2024 13:09:27 +0000
Message-ID: <244549.rc1554965444@nixpkgs.nixlore.dev>
In-Reply-To: <244549.rc1546925410@nixpkgs.nixlore.dev>
References: <244549@nixpkgs.nixlore.dev> <244549.rc1546925410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244549#discussion_r1554965444
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/netbox-agent.nix b/nixos/modules/services/misc/netbox-agent.nix
> @@ -0,0 +1,67 @@
> [...]
> +      after = [ "network-online.target" ];
> +
> +      serviceConfig = {
> +        Type = "oneshot";
> +        # We could link directly into pkgs.tzdata, but at least timedatectl seems
> +        # to expect the symlink to point directly to a file in etc.
> +        # Setting the "debian timezone file" to point at /dev/null stops it doing anything.
> +        ExecStart = "${lib.getExe pkgs.netbox-agent} -c ${settingsFormat.generate "netbox-agent-config.yaml" cfg.settings}";

I added some options but I may have missed some important ones. I don't know enough how do the system state scrapping tools work to add some finer grained (like dynamic user with extra capabilities)
