From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Fri, 14 Jan 2022 16:26:18 +0000
Message-ID: <153072.rc784982283@nixpkgs.nixlore.dev>
In-Reply-To: <153072.patch.63686e66b744@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev> <153072.patch.63686e66b744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#discussion_r784982283
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/nomachine.nix b/nixos/modules/services/admin/nomachine.nix
> @@ -0,0 +1,258 @@
> [...]
> +
> +    networking.firewall.allowedTCPPorts = mkIf (cfg.openFirewall) [ 4000 ];
> +
> +    systemd.services."nxserver" = {
> +      description = "NoMachine Server daemon";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "syslog.target" "network.target" "network-online.target" ];
> +      wants = [ "network-online.target" ];

`nxserver` doesn't seem to like it when the display manager is started before it or restarted while it's running. I had to manually restart it a lot while testing, but to make this automatic, we could bind it to `display-manager.service` and make sure it starts after it.
```suggestion
      after = [ "syslog.target" "network.target" "network-online.target" "display-manager.service" ];
      wants = [ "network-online.target" ];
      bindsTo = [ "display-manager.service" ];
```
