From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wpa_supplicant: add safe secret handling
Date: Sat, 25 Sep 2021 10:23:45 +0000
Message-ID: <134618.r763580703@nixpkgs.nixlore.dev>
In-Reply-To: <134618@nixpkgs.nixlore.dev>
References: <134618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134618#pullrequestreview-763580703
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The test fails at assertion `assert "Connection established." in status`.

Build command: `nix build github:rnhmjoj/nixpkgs/e6ef8072f46aa299e8fef7589402821726cd06f2#nixosTests.wpa_supplicant`
Path: `/nix/store/14j348lhcgd5iddg9ck2adil9zzqk09h-vm-test-run-wpa_supplicant`

The complete output of `"echo status | wpa_cli -i wlan1` is:
```
wpa_cli v2.9
Copyright (c) 2004-2019, Jouni Malinen <j@w1.fi> and contributors

This software may be distributed under the terms of the BSD license.
See README for more details.



Interactive mode

> status
bssid=02:00:00:00:00:00
freq=2442
ssid=nixos-test
id=0
mode=station
pairwise_cipher=TKIP
group_cipher=TKIP
key_mgmt=WPA2-PSK
wpa_state=COMPLETED
p2p_device_address=42:00:00:00:01:00
address=02:00:00:00:01:00
uuid=572cf82f-c957-5653-9b16-b5cfb298abf1
```
