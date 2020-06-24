From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mbim-network: init
Date: Wed, 24 Jun 2020 09:19:06 +0000
Message-ID: <91372.rc444760124@nixpkgs.nixlore.dev>
In-Reply-To: <91372.patch.e39e79017bc8@nixpkgs.nixlore.dev>
References: <91372@nixpkgs.nixlore.dev> <91372.patch.e39e79017bc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91372#discussion_r444760124
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mbim-network.nix b/nixos/modules/services/networking/mbim-network.nix
> @@ -0,0 +1,126 @@
> [...]
> +  # For each configured device, create a systemd unit to run mbim-network.
> +  config = mkIf (cfg.devices != { }) {
> +    systemd.services = listToAttrs (mapAttrsFlatten
> +      (name: value: nameValuePair (cleanName name) (makeSystemdUnit value name))
> +      cfg.devices);
> +
> +    # TODO: consider adding systemd timers or similar to check the status of the
> +    # connection on an ongoing basis and to restart this unit if need be.

TODOs should be stuff that's really actionable. We don't know yet how stable it is, so could very well just drop this comment.
