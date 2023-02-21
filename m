From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tts: init
Date: Tue, 21 Feb 2023 15:45:39 +0000
Message-ID: <213232.rc1113247282@nixpkgs.nixlore.dev>
In-Reply-To: <213232.rc1101716095@nixpkgs.nixlore.dev>
References: <213232@nixpkgs.nixlore.dev> <213232.rc1101716095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213232#discussion_r1113247282
X-GitHub-Login: SuperSandro2000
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

network-online target is a bit cursed especially if you have many network interfaces because of that it is often failing and people including me overwrite it to be a noop or disable it entirely.
