From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tts: init
Date: Thu, 09 Feb 2023 16:26:10 +0000
Message-ID: <213232.rc1101726939@nixpkgs.nixlore.dev>
In-Reply-To: <213232.rc1101716095@nixpkgs.nixlore.dev>
References: <213232@nixpkgs.nixlore.dev> <213232.rc1101716095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213232#discussion_r1101726939
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/tts.nix b/nixos/modules/services/audio/tts.nix
> @@ -0,0 +1,151 @@
> [...]
> +  config = let
> +    inherit (lib) mkIf mapAttrs' nameValuePair optionalString concatMapStringsSep escapeShellArgs;
> +  in mkIf (cfg.servers != {}) {
> +    systemd.services = mapAttrs' (server: options:
> +      nameValuePair "tts-${server}" {
> +        description = "Coqui TTS server instance ${server}";
> +        after = [
> +          "network-online.target"

Shouldn't this be enough as is?

```
# /etc/systemd/system/network-online.target
#  SPDX-License-Identifier: LGPL-2.1-or-later
#
#  This file is part of systemd.
#
#  systemd is free software; you can redistribute it and/or modify it
#  under the terms of the GNU Lesser General Public License as published by
#  the Free Software Foundation; either version 2.1 of the License, or
#  (at your option) any later version.

[Unit]
Description=Network is Online
Documentation=man:systemd.special(7)
Documentation=https://systemd.io/NETWORK_ONLINE
After=network.target
