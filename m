From: "rytec-nl" <rytec-nl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Sun, 13 Feb 2022 14:28:56 +0000
Message-ID: <153072.rc805343123@nixpkgs.nixlore.dev>
In-Reply-To: <153072.rc784982283@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev> <153072.rc784982283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#discussion_r805343123
X-GitHub-Login: rytec-nl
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

I blindly copied what you suggested, I had no issue so far. Could you tell me how to reproduce the issue so I can test is as well?
