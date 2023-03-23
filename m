From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/woodpecker: refactor to multi-agents setup
Date: Thu, 23 Mar 2023 14:22:55 +0000
Message-ID: <221877.rc1146279395@nixpkgs.nixlore.dev>
In-Reply-To: <221877.patch.6048912d8bdb@nixpkgs.nixlore.dev>
References: <221877@nixpkgs.nixlore.dev> <221877.patch.6048912d8bdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221877#discussion_r1146279395
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/woodpecker/agents.nix b/nixos/modules/services/continuous-integration/woodpecker/agents.nix
> @@ -0,0 +1,144 @@
> [...]
> +        BindReadOnlyPaths = [
> +          "-/etc/resolv.conf"
> +          "-/etc/nsswitch.conf"
> +          "-/etc/ssl/certs"
> +          "-/etc/static/ssl/certs"
> +          "-/etc/hosts"
> +          "-/etc/localtime"
> +        ];

are these needed? `ProtectSystem` should already ro-mount all of `/etc`, and we can't recall it blanking these out
