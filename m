From: "jwygoda" <jwygoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/litestream: init
Date: Mon, 12 Jul 2021 19:08:15 +0000
Message-ID: <129468.rc668185273@nixpkgs.nixlore.dev>
In-Reply-To: <129468.rc665821867@nixpkgs.nixlore.dev>
References: <129468@nixpkgs.nixlore.dev> <129468.rc665821867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129468#discussion_r668185273
X-GitHub-Login: jwygoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/litestream.nix b/nixos/modules/services/network-filesystems/litestream.nix
> @@ -0,0 +1,57 @@
> [...]
> +    systemd.services.litestream = {
> +      description = "Litestream";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "networking.target" ];
> +      script = ''
> +        exec ${cfg.package}/bin/litestream replicate
> +      '';
> +      serviceConfig = {

Thanks for the tip. I've added this bit to the docs to keep it simple. It turns out litestream also needs an execute permission to parent dirs.
