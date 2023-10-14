From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spurious messages when setting environment.usrbinenv to null
Date: Sat, 14 Oct 2023 12:36:59 +0000
Message-ID: <260658.c1762882620@nixpkgs.nixlore.dev>
In-Reply-To: <260658@nixpkgs.nixlore.dev>
References: <260658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260658#issuecomment-1762882620
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somewhat related, `systemd-update-done.service` will error when it tries to `stat` the (non-existent) `/usr`.

Wrapping the service to make `/usr` and remove it again seems to work.
```nix
  systemd.services.systemd-update-done.serviceConfig.ExecStart = [
    "" # clear
    (
      pkgs.writeShellScript "systemd-update-done-wrapper" ''
        mkdir -p /usr
        ${pkgs.systemd}/lib/systemd/systemd-update-done
        rmdir --ignore-fail-on-non-empty /usr
      ''
    )
  ];
```

The implementation of the first fix proposed above also seems to work.
```nix
  system.activationScripts.usrbinenv =
    lib.mkIf (config.environment.usrbinenv == null) (
      lib.mkForce ''
        rm -f /usr/bin/env
        mkdir -p /usr/bin
        rmdir --ignore-fail-on-non-empty /usr/bin /usr
      ''
    );
```
