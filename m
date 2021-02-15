From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/uptermd: init
Date: Mon, 15 Feb 2021 18:24:01 +0000
Message-ID: <112682.rc576364973@nixpkgs.nixlore.dev>
In-Reply-To: <112682.patch.18ffb9690cec@nixpkgs.nixlore.dev>
References: <112682@nixpkgs.nixlore.dev> <112682.patch.18ffb9690cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112682#discussion_r576364973
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/uptermd.nix b/nixos/modules/services/networking/uptermd.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +    systemd.services.uptermd = {
> +      description = "Upterm Daemon";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +
> +      serviceConfig = {
> +        DynamicUser = true;

Please define `StateDirectory` here to give the process a persistent location on disk.
You can also set `WorkingDirectory=$STATE_DIRECTORY` IIRC to ensure it runs in the directory with it's state (so you can use relative paths in configuration files).
