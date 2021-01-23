From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Sat, 23 Jan 2021 18:25:52 +0000
Message-ID: <110615.rc563183420@nixpkgs.nixlore.dev>
In-Reply-To: <110615.patch.0fd29f6ce02e@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev> <110615.patch.0fd29f6ce02e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#discussion_r563183420
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire.nix b/nixos/modules/services/desktops/pipewire.nix
> @@ -46,12 +66,127 @@ in {
> [...]
> +                nice.level = -11;
> +                rt.prio = 20;
> +                rt.time.soft = 200000;
> +                rt.time.hard = 200000;
> +              };
> +              flags = "ifexists|nofail";
> +            };
> +            libpipewire-module-protocol-native = null;

This needs to be ordered in order for pipewire to work on my machine (thus the sortProperties in the generation), though I'm not too sure about how nice it looks with `libpipewire-module-protocol-native = { _priority = -100; _content = "null"; };` being what I have locally.
