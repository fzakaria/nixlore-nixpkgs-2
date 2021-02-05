From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Fri, 05 Feb 2021 18:05:10 +0000
Message-ID: <110615.rc571153110@nixpkgs.nixlore.dev>
In-Reply-To: <110615.rc570794930@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev> <110615.rc570794930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#discussion_r571153110
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire-media-session.nix b/nixos/modules/services/desktops/pipewire/pipewire-media-session.nix
> @@ -0,0 +1,336 @@
> [...]
> +        type = types.attrs;
> +        description = ''
> +          Configuration for the bluez5 monitor.
> +        '';
> +        default = {
> +          # bluez-monitor config file
> +          properties = {
> +            # msbc is not expected to work on all headset + adapter combinations.

I think that was what [this comment](https://github.com/NixOS/nixpkgs/pull/110615#issuecomment-769980318) and its immediate replies were getting at.

> looks like this session manager is now mandatory or it does not work

More specifically 'a' session manager is mandatory (always has been) but this is the only one that is packaged for now. Does `mkEnableOption` support setting the option to true by default?
