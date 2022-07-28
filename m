From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system.autoUpgrade: add boot option
Date: Thu, 28 Jul 2022 13:15:36 +0000
Message-ID: <183307.rc932204263@nixpkgs.nixlore.dev>
In-Reply-To: <183307.patch.8457d9277a53@nixpkgs.nixlore.dev>
References: <183307@nixpkgs.nixlore.dev> <183307.patch.8457d9277a53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183307#discussion_r932204263
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -223,7 +234,7 @@ in {
>          ''}
>  
>          if [ "''${booted}" = "''${built}" ]; then
> -          ${nixos-rebuild} switch ${toString cfg.flags}
> +          ${nixos-rebuild} ${toString (cfg.target)} ${toString cfg.flags}

The argument is already a string, so `toString` shouldn't be necessary here.
