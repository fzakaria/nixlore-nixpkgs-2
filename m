From: "cawilliamson" <cawilliamson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bluetooth module failing - Missing argument for -f
Date: Thu, 18 Feb 2021 19:04:57 +0000
Message-ID: <113628.c781568977@nixpkgs.nixlore.dev>
In-Reply-To: <113628@nixpkgs.nixlore.dev>
References: <113628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113628#issuecomment-781568977
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just had this issue myself - here's a quick bodge workaround (looks like the issue is with those single quotes in the exec command):

```
{ pkgs, ... }:

systemd.services.bluetooth.serviceConfig.ExecStart = [
  ""
  "${pkgs.bluez}/libexec/bluetooth/bluetoothd -f /etc/bluetooth/main.conf"
];
```

Obviously this isn't a real *fix* but it got me past the issue for now and I'll need to remember to come back later and remove it.
