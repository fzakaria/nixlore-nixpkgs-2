From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbox-agent: init at unstable-2023-03-19
Date: Mon, 01 Apr 2024 22:35:32 +0000
Message-ID: <244549.rc1546925410@nixpkgs.nixlore.dev>
In-Reply-To: <244549.patch.99fb39712827@nixpkgs.nixlore.dev>
References: <244549@nixpkgs.nixlore.dev> <244549.patch.99fb39712827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244549#discussion_r1546925410
X-GitHub-Login: RaitoBezarius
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

no hardening?
