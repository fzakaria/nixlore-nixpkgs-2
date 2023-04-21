From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{consul-template,vault-agent}: init
Date: Fri, 21 Apr 2023 21:37:49 +0000
Message-ID: <216230.rc1174178950@nixpkgs.nixlore.dev>
In-Reply-To: <216230.rc1173800833@nixpkgs.nixlore.dev>
References: <216230@nixpkgs.nixlore.dev> <216230.rc1173800833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216230#discussion_r1174178950
X-GitHub-Login: pennae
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

we've no idea how any of these work or are used, just notice that this setting in particular might be not very effective. if it works as is now then we'd say it's good as is.
