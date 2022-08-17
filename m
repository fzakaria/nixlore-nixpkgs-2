From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/endlessh-go: add module
Date: Wed, 17 Aug 2022 05:08:43 +0000
Message-ID: <187026.rc947454863@nixpkgs.nixlore.dev>
In-Reply-To: <187026.patch.99dc9b9c164a@nixpkgs.nixlore.dev>
References: <187026@nixpkgs.nixlore.dev> <187026.patch.99dc9b9c164a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187026#discussion_r947454863
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/endlessh-go.nix b/nixos/modules/services/security/endlessh-go.nix
> @@ -0,0 +1,96 @@
> [...]
> +          "-port=${toString port}"
> +        ] ++ optionals prometheus.enable [
> +          "-enable_prometheus"
> +          "-prometheus_host=${prometheus.listenAddress}"
> +          "-prometheus_port=${toString prometheus.port}"
> +        ] ++ optionals extraOptions);
> +        KillSignal = "SIGTERM";
> +        AmbientCapabilities = "CAP_NET_BIND_SERVICE";

should only be applied when actually necessary (ie, some port < 1024)
