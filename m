From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: Add Bluetooth
Date: Mon, 31 Aug 2020 10:17:54 +0000
Message-ID: <89461.c683693291@nixpkgs.nixlore.dev>
In-Reply-To: <89461@nixpkgs.nixlore.dev>
References: <89461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89461#issuecomment-683693291
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking something like

```
{ pkgs, lib, ... }:
{
  nixpkgs.config.packageOverrides = with lib; pkgs: rec {
...
    wireshark-cli =
      let pcapNoBluetooth = pkgs.libpcap.override { withBluez = false; }; in
      pkgs.wireshark-cli.overrideAttrs (oldAttr: {
        buildInputs = [ pcapNoBluetooth ] ++ oldAttr.buildInputs;  # THIS LINE IS IMPORTANT
      });
```

(untested)
