From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/home-assistant: harden systemd service
Date: Sun, 25 Apr 2021 08:15:07 +0000
Message-ID: <120526.rc619772895@nixpkgs.nixlore.dev>
In-Reply-To: <120526.patch.f41349d30d5e@nixpkgs.nixlore.dev>
References: <120526@nixpkgs.nixlore.dev> <120526.patch.f41349d30d5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120526#discussion_r619772895
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/home-assistant.nix b/nixos/modules/services/misc/home-assistant.nix
> @@ -251,16 +251,54 @@ in {
> [...]
> +          "cap_net_admin"
> +        ];
> +        CapabilityBoundingSet = [
> +          "cap_net_raw"
> +          "cap_net_admin"
> +        ];
> +        LockPersonality = true;
> +        MemoryDenyWriteExecute = true;

Do we have any node.js plugins around? This would crash them.
