From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bluetooth: add support for disabling plugins
Date: Tue, 16 Feb 2021 03:19:31 +0000
Message-ID: <112493.rc576525182@nixpkgs.nixlore.dev>
In-Reply-To: <112493.rc574307715@nixpkgs.nixlore.dev>
References: <112493@nixpkgs.nixlore.dev> <112493.rc574307715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112493#discussion_r576525182
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/bluetooth.nix b/nixos/modules/services/hardware/bluetooth.nix
> @@ -38,88 +60,81 @@ in {
> [...]
> +            "--noplugin=${concatStringsSep "," cfg.disabledPlugins}";
> +        in
> +        {
> +          wantedBy = [ "bluetooth.target" ];
> +          aliases = [ "dbus-org.bluez.service" ];
> +          serviceConfig.ExecStart = [
> +            ""
> +            "${package}/libexec/bluetooth/bluetoothd ${concatStringsSep " " args}"

Agree, thanks, fixed.
