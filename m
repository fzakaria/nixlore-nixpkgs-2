From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/zigbee2mqtt: apply rfc42 and harden systemd unit
Date: Sat, 24 Apr 2021 13:51:31 +0000
Message-ID: <120529.c826096447@nixpkgs.nixlore.dev>
In-Reply-To: <120529@nixpkgs.nixlore.dev>
References: <120529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120529#issuecomment-826096447
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixos test now fails because the serial port is required to be mounted into the /dev mount namespace. Even if I set `config.serial.port = "/dev/ttyACM0";`. This means we cannot test this like that anymore.

```
machine # [    9.938603] systemd[840]: zigbee2mqtt.service: Failed to set up mount namespacing: /run/systemd/unit-root/dev/ttyACM0: No such file or directory
machine # [    9.947839] systemd[840]: zigbee2mqtt.service: Failed at step NAMESPACE spawning /nix/store/fcvzh327ckmbaljd3wfrj06d5h98636x-unit-script-zigbee2mqtt-pre-start/bin/zigbee2mqtt-pre-start: No such file or directory
```


Is everybody okay with dropping the NixOS test in favor of these hardening options? If not, what are the alternatives?
