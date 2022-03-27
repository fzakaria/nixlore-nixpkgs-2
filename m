From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NVIDIA v495.x driver spamming dbus-messages
Date: Sun, 27 Mar 2022 02:39:36 +0000
Message-ID: <163294.c1079821361@nixpkgs.nixlore.dev>
In-Reply-To: <163294@nixpkgs.nixlore.dev>
References: <163294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163294#issuecomment-1079821361
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inspired by https://bbs.archlinux.org/viewtopic.php?id=270972 here's a temporary fix by black-holing the spam:
```nix
{pkgs, ...}: {
  services.dbus.packages = [
    (pkgs.writeTextDir "/etc/dbus-1/system.d/nvidia-fake-powerd.conf" ''
      <!DOCTYPE busconfig PUBLIC
       "-//freedesktop//DTD D-BUS Bus Configuration 1.0//EN"
       "http://www.freedesktop.org/standards/dbus/1.0/busconfig.dtd">
      <busconfig>
        <policy user="messagebus">
          <allow own="nvidia.powerd.server"/>
        </policy>
        <policy context="default">
          <allow send_destination="nvidia.powerd.server"/>
          <allow receive_sender="nvidia.powerd.server"/>
        </policy>
      </busconfig>
    '')
  ];

  systemd.services.nvidia-fake-powerd = {
    description = "NVIDIA fake powerd service";
    wantedBy = ["default.target"];
    aliases = ["dbus-nvidia.fake-powerd.service"];

    serviceConfig = {
      Type = "dbus";
      BusName = "nvidia.powerd.server";
      ExecStart = "${pkgs.dbus}/bin/dbus-test-tool black-hole --system --name=nvidia.powerd.server";
      User = "messagebus";
      Group = "messagebus";
      LimitNPROC = 2;
      ProtectHome = true;
      ProtectSystem = "full";
    };
  };
}
```
