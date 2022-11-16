From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playerctl: add daemon service
Date: Wed, 16 Nov 2022 15:11:45 +0000
Message-ID: <200654.rc1024136596@nixpkgs.nixlore.dev>
In-Reply-To: <200654.patch.14422223df36@nixpkgs.nixlore.dev>
References: <200654@nixpkgs.nixlore.dev> <200654.patch.14422223df36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200654#discussion_r1024136596
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/playerctld.nix b/nixos/modules/services/desktops/playerctld.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +let
> +  cfg = config.services.playerctld;
> +in
> +{
> +  options.services.playerctld = {
> +
> +    enable = mkEnableOption (lib.mdDoc "Enable the playerctld daemon.");

Suggestion:
```nix
enable = mkEnableOption (lib.mdDoc "playerctld daemon");
```

Because `mkEnableOption` already prefixes the "Enable" part and appends a period at the end.
