From: "rytec-nl" <rytec-nl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Sun, 02 Jan 2022 13:21:40 +0000
Message-ID: <153072.rc777210176@nixpkgs.nixlore.dev>
In-Reply-To: <153072.rc777114885@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev> <153072.rc777114885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#discussion_r777210176
X-GitHub-Login: rytec-nl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/nomachine.nix b/nixos/modules/services/admin/nomachine.nix
> @@ -0,0 +1,247 @@
> [...]
> +        setgid = true;
> +      };
> +    };
> +
> +    systemd.services."nxserver" = {
> +      description = "NoMachine Server daemon";
> +      wantedBy    = [ "multi-user.target" ];
> +      after       = [ "syslog.target" "network.target" "network-online.target" "sshd.service" "http-daemon.target.service" "htd.service" ];

I pretty much copied the systemd file provided by NoMachine, they can indeed be removed. I think its possible to enable ssh and http features in the packages. So they would be optional requirements later on when implemented in the derivation/service.
