From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/evdevremapkeys: init
Date: Wed, 29 Jul 2020 07:52:49 +0000
Message-ID: <94100.rc462107717@nixpkgs.nixlore.dev>
In-Reply-To: <94100.rc461942480@nixpkgs.nixlore.dev>
References: <94100@nixpkgs.nixlore.dev> <94100.rc461942480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94100#discussion_r462107717
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/evdevremapkeys.nix b/nixos/modules/services/hardware/evdevremapkeys.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  config = mkIf (cfg.devices != []) {
> +
> +    systemd.services.evdevremapkeys = {
> +      description = "Remap Evdev Input";
> +      after = [ "systemd-udev-settle.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {

I think he means:

Can we run the daemon as a `DynamicUser=yes`  instead of as `root`

Also we could set things like:

```
RestrictAddressFamilies=AF_NETLINK
PrivateTmp=yes
```

Etc.. (See `man systemd.exec` for more isolation options)

However I expect that this unit probably _has_ to run as root to be able to create new input events
