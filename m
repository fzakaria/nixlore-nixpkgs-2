From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: Allow activation scripts to restart units
Date: Thu, 09 Sep 2021 09:32:47 +0000
Message-ID: <137124.rc705158198@nixpkgs.nixlore.dev>
In-Reply-To: <137124.patch.e8388f857467@nixpkgs.nixlore.dev>
References: <137124@nixpkgs.nixlore.dev> <137124.patch.e8388f857467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137124#discussion_r705158198
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/restart-by-activation-script.nix b/nixos/tests/restart-by-activation-script.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +    system.activationScripts.test = {
> +      supportsDryActivation = true;
> +      text = ''
> +        if [ -e /test-the-activation-script ]; then
> +          if [ "$NIXOS_ACTION" != dry-activate ]; then
> +            touch /activation-was-run
> +            echo restart-me.service > /run/systemd/activation-restart-list

The tests also need to be updated to the new path.
