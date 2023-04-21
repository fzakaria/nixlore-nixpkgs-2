From: "tcheronneau" <tcheronneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{consul-template,vault-agent}: init
Date: Fri, 21 Apr 2023 19:51:19 +0000
Message-ID: <216230.rc1174115781@nixpkgs.nixlore.dev>
In-Reply-To: <216230.rc1173800833@nixpkgs.nixlore.dev>
References: <216230@nixpkgs.nixlore.dev> <216230.rc1173800833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216230#discussion_r1174115781
X-GitHub-Login: tcheronneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vault-agent.nix b/nixos/modules/services/security/vault-agent.nix
> @@ -0,0 +1,133 @@
> [...]
> +        RuntimeDirectory = flavour;
> +        ExecStart = "${getExe instance.package} ${optionalString ((getName instance.package) == "vault") "agent"} -config ${configFile}";
> +        ExecReload = "${pkgs.coreutils}/bin/kill -SIGHUP $MAINPID";
> +        PrivateDevices = true;
> +        PrivateTmp = true;
> +        ProtectSystem = "full";
> +        ProtectHome = "read-only";
> +        AmbientCapabilities = "cap_ipc_lock";

I pretty much took what was in the documentation from the agent itself to be honest. 
But indeed I forgot about the bounding set. 
I did some testing on my side I use root to simplify my life mostly. 
It's to avoid managing permission on location I need to render the templates. 
But it could run as a non privileged user.
