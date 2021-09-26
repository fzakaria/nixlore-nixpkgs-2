From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/logiops init
Date: Sun, 26 Sep 2021 13:03:29 +0000
Message-ID: <124158.rc716201439@nixpkgs.nixlore.dev>
In-Reply-To: <124158.patch.15d7e69cf282@nixpkgs.nixlore.dev>
References: <124158@nixpkgs.nixlore.dev> <124158.patch.15d7e69cf282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124158#discussion_r716201439
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/logiops.nix b/nixos/modules/services/hardware/logiops.nix
> @@ -0,0 +1,139 @@
> [...]
> +  config = mkIf cfg.enable {
> +    systemd.services.logiops = {
> +      description = "Logitech Configuration Daemon";
> +      startLimitIntervalSec = 0;
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = "${pkgs.logiops}/bin/logid";
> +        User = "root";

Hi, I've also been tooling around with writing a service for logiops and I found out how to get around running the service as root. This is my config so far:

```
services.udev.extraRules = ''
  KERNEL=="uinput", GROUP="input", MODE:="0660", OPTIONS+="static_node=uinput"
  SUBSYSTEM=="hidraw", ATTRS{idVendor}=="046d", MODE="0660", GROUP="input"
'';
```

And in the service:

```
DynamicUser = true;
SupplementaryGroups = "input";
NoNewPrivileges = true;
ProtectSystem = "strict";
ProtectHome = true;
ProtectProc = "invisible";
ProcSubset = "pid";
PrivateTmp = true;
PrivateUsers = true;
PrivateMounts = true;
ProtectKernelTunables = true;
ProtectKernelModules = true;
ProtectKernelLogs = true;
ProtectControlGroups = true;
RestrictNamespaces = true;
```

Which seems to be working, as far as the Systemd restrictions go. Any thoughts?
