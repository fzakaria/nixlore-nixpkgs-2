From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pulseaudio: hsphfpd implementation
Date: Fri, 30 Oct 2020 03:10:29 +0000
Message-ID: <101787.c719144155@nixpkgs.nixlore.dev>
In-Reply-To: <101787@nixpkgs.nixlore.dev>
References: <101787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101787#issuecomment-719144155
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eadwu Enabling debug mode should be something like the following options:

```nix
hardware.pulseaudio.daemon.logLevel = "debug";
systemd.services.bluetooth.serviceConfig.ExecStart = [ "" "${hardware.bluetooth.package}/libexec/bluetooth/bluetoothd -d" ];
```
