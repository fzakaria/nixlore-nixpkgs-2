From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: Allow activation scripts to restart units
Date: Thu, 09 Sep 2021 05:52:47 +0000
Message-ID: <137124.rc704978934@nixpkgs.nixlore.dev>
In-Reply-To: <137124.patch.e8388f857467@nixpkgs.nixlore.dev>
References: <137124@nixpkgs.nixlore.dev> <137124.patch.e8388f857467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137124#discussion_r704978934
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -18,6 +18,12 @@
>  my $restartListFile = "/run/systemd/restart-list";
>  my $reloadListFile = "/run/systemd/reload-list";
>  
> +# Parse restart/reload requests by the activation script
> +my $restartByActivationFile = "/run/systemd/activation-restart-list";
> +my $reloadByActivationFile = "/run/systemd/activation-reload-list";
> +my $dryRestartByActivationFile = "/run/systemd/dry-activation-restart-list";
> +my $dryReloadByActivationFile = "/run/systemd/dry-activation-reload-list";

How about not fiddling with systemd's internal runtime directory?

```suggestion
my $restartByActivationFile = "/run/activation-restart-list";
my $reloadByActivationFile = "/run/activation-reload-list";
my $dryRestartByActivationFile = "/run/dry-activation-restart-list";
my $dryReloadByActivationFile = "/run/dry-activation-reload-list";
```

This might also work:

```suggestion
my $restartByActivationFile = "/run/nixos/activation-restart-list";
my $reloadByActivationFile = "/run/nixos/activation-reload-list";
my $dryRestartByActivationFile = "/run/nixos/dry-activation-restart-list";
my $dryReloadByActivationFile = "/run/nixos/dry-activation-reload-list";
```
