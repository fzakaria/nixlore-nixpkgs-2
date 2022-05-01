From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] persistent-evdev: init at unstable-2022-01-14
Date: Sun, 01 May 2022 15:14:20 +0000
Message-ID: <163226.rc862487820@nixpkgs.nixlore.dev>
In-Reply-To: <163226.patch.3f1ec25f902b@nixpkgs.nixlore.dev>
References: <163226@nixpkgs.nixlore.dev> <163226.patch.3f1ec25f902b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163226#discussion_r862487820
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/persistent-evdev.nix b/nixos/modules/services/misc/persistent-evdev.nix
> @@ -0,0 +1,66 @@
> [...]
> +    systemd.services.persistent-evdev = {
> +      documentation = [ "https://github.com/aiberia/persistent-evdev/blob/master/README.md" ];
> +      description = "Persistent evdev proxy";
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        Restart = "on-failure";
> +        ExecStart = "${pkgs.persistent-evdev}/bin/persistent-evdev.py %E/${"persistent-evdev.json"}";

```suggestion
        ExecStart = "${pkgs.persistent-evdev}/bin/persistent-evdev.py %E/persistent-evdev.json";
```
although it's generally preferrable to not dump configuration files into `/etc` whenever feasible. is there a utility that needs access to this file at runtime? if not it'd be better to remove the file from /etc (not least because with this unit changes in the config would not restart the service!)
