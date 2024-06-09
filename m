From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playerctl: add daemon service
Date: Sun, 09 Jun 2024 12:26:31 +0000
Message-ID: <200654.rc1632257211@nixpkgs.nixlore.dev>
In-Reply-To: <200654.patch.14422223df36@nixpkgs.nixlore.dev>
References: <200654@nixpkgs.nixlore.dev> <200654.patch.14422223df36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200654#discussion_r1632257211
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/playerctld.nix b/nixos/modules/services/desktops/playerctld.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +    package = lib.mkPackageOption pkgs "playerctl" { };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.user.services.playerctld = {
> +      description = "Playerctld daemon to track media player activity";
> +      wantedBy = [ "multi-user.target" ];

If you want to install this service as a user service, are you sure you want to use the `multi-user.target`? I only know this target from the system level instance. Does it transparently find, that this is what you want to depend upon? 

When I list the user targets, I see only these:

```
$ systemctl --user list-units --type=target
  UNIT           LOAD   ACTIVE SUB    DESCRIPTION
  basic.target   loaded active active Basic System
  default.target loaded active active Main User Target
  paths.target   loaded active active Paths
  sockets.target loaded active active Sockets
  timers.target  loaded active active Timers
```
