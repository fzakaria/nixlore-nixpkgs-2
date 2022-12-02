From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubo: make the configuration options idempotent
Date: Fri, 02 Dec 2022 12:34:03 +0000
Message-ID: <199731.rc1038100536@nixpkgs.nixlore.dev>
In-Reply-To: <199731.rc1017877267@nixpkgs.nixlore.dev>
References: <199731@nixpkgs.nixlore.dev> <199731.rc1017877267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199731#discussion_r1038100536
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/kubo.nix b/nixos/modules/services/network-filesystems/kubo.nix
> @@ -5,6 +5,27 @@ let
> [...]
> +  # It is also randomly generated each time and is thus a source of non-determinism.
> +  # The "Pinning" section contains the "RemoteServices" section, which would prevent
> +  # the daemon from starting as that setting can't be changed via ipfs config replace.
> +  defaultConfig = builtins.removeAttrs rawDefaultConfig [ "Identity" "Pinning" ];
> +
> +  customizedConfig = lib.recursiveUpdate defaultConfig cfg.settings;
> +
> +  configFile = settingsFormat.generate "kubo-config.json" customizedConfig;

By using `lib.importJSON`, the line became short enough that I could combine it with another line without it becoming too long.
