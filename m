From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/isso: systemd unit hardening
Date: Thu, 07 Oct 2021 08:42:11 +0000
Message-ID: <140840.rc723972579@nixpkgs.nixlore.dev>
In-Reply-To: <140840.patch.1c659c9958d1@nixpkgs.nixlore.dev>
References: <140840@nixpkgs.nixlore.dev> <140840.patch.1c659c9958d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140840#discussion_r723972579
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/isso.nix b/nixos/modules/services/web-apps/isso.nix
> @@ -63,6 +63,29 @@ in {
> [...]
> +        ProtectKernelLogs = true;
> +        ProtectKernelModules = true;
> +        ProtectKernelTunables = true;
> +        ProtectProc = "invisible";
> +        RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];
> +        RestrictNamespaces = true;
> +        RestrictRealtime = true;
> +        RestrictSUIDSGID = true;

This is already implicitly enabled via `DynamicUser=`
