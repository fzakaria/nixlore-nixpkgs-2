From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/podman: add user socket/service
Date: Wed, 08 Jun 2022 21:19:41 +0000
Message-ID: <176809.rc892876760@nixpkgs.nixlore.dev>
In-Reply-To: <176809.rc892729356@nixpkgs.nixlore.dev>
References: <176809@nixpkgs.nixlore.dev> <176809.rc892729356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176809#discussion_r892876760
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
> @@ -153,6 +153,12 @@ in
>        systemd.sockets.podman.wantedBy = [ "sockets.target" ];
>        systemd.sockets.podman.socketConfig.SocketGroup = "podman";
>  
> +      systemd.user.services.podman.serviceConfig = {
> +        ExecStart = [ "" "${cfg.package}/bin/podman $LOGGING system service" ];

Yes, empty string overrides the default so we can use our wrapped package.
