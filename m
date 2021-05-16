From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: harden systemd units
Date: Sun, 16 May 2021 16:42:24 +0000
Message-ID: <123258.rc633111599@nixpkgs.nixlore.dev>
In-Reply-To: <123258.rc633110941@nixpkgs.nixlore.dev>
References: <123258@nixpkgs.nixlore.dev> <123258.rc633110941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123258#discussion_r633111599
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -21,15 +21,41 @@ let
> [...]
> +      "AF_INET"
> +      "AF_INET6"
> +    ];
> +    RestrictNamespaces = true;
> +    RestrictRealtime = true;
> +    RestrictSUIDSGID = true;
> +    SystemCallArchitectures = "native";
> +    SystemCallFilter = "@system-service ~@resources ~@ipc ~@keyring ~@resources ~@setuid";

Is it intentional to have `~@resources` there twice? Also how does this affect a call to systemctl (for example to restart another service as configured in `security.acme.certs.<cert>.postRun`)?
