From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bluetooth: more fallout from #112493
Date: Thu, 18 Feb 2021 14:23:40 +0000
Message-ID: <113600.c781378740@nixpkgs.nixlore.dev>
In-Reply-To: <113600@nixpkgs.nixlore.dev>
References: <113600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113600#issuecomment-781378740
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you're welcome.
until this is in and hit the channel I'm running with this, if anyone needs it:
```
  systemd.services.bluetooth.serviceConfig.ExecStart = let
    inherit (lib) optional concatStringsSep escapeShellArgs;
    cfg = config.hardware.bluetooth;
    package = cfg.package;
    hasDisabledPlugins = builtins.length cfg.disabledPlugins > 0;

    args = [ "-f" "/etc/bluetooth/main.conf" ]
      ++ optional hasDisabledPlugins
      "--noplugin=${concatStringsSep "," cfg.disabledPlugins}";
  in [
    ""
    "${package}/libexec/bluetooth/bluetoothd ${escapeShellArgs args}"
  ];
```
