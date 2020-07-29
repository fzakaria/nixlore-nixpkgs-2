From: "q3k" <q3k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/evdevremapkeys: init
Date: Wed, 29 Jul 2020 16:29:34 +0000
Message-ID: <94100.rc462430608@nixpkgs.nixlore.dev>
In-Reply-To: <94100.rc461942480@nixpkgs.nixlore.dev>
References: <94100@nixpkgs.nixlore.dev> <94100.rc461942480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94100#discussion_r462430608
X-GitHub-Login: q3k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/evdevremapkeys.nix b/nixos/modules/services/hardware/evdevremapkeys.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  config = mkIf (cfg.devices != []) {
> +
> +    systemd.services.evdevremapkeys = {
> +      description = "Remap Evdev Input";
> +      after = [ "systemd-udev-settle.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {

I'm going to take a look if this is possible to harden by running as a less privileged user. But I'm also not expecting much.
