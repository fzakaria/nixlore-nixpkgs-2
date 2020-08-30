From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: Add Bluetooth
Date: Sun, 30 Aug 2020 20:03:58 +0000
Message-ID: <89461.c683464059@nixpkgs.nixlore.dev>
In-Reply-To: <89461@nixpkgs.nixlore.dev>
References: <89461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89461#issuecomment-683464059
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor this variant not worked:
```
{ pkgs, lib, ... }:
{
  nixpkgs.config.packageOverrides = with lib; pkgs: rec {
...
    wireshark-cli = pkgs.wireshark-cli.overrideAttrs (oldAttr: {
      pcap = pkgs.libpcap.override { withBluez = false; };
    });
```
wireshark-cli building with bluetooth.
