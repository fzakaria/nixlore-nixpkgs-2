From: "mebubo" <mebubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [20.09] 3-minute delay at boot waiting for wpa_supplicant to restart; may also result in failure to configure the wireless interface
Date: Mon, 21 Dec 2020 19:54:39 +0000
Message-ID: <107341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107341
X-GitHub-Login: mebubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #104722 (backported to 20.09 as 645b8a3749d683181736c7ced2a77a5bcd01942a), the boot process hangs for 3 minutes on this message:
```
[***   ] A start job is running for Wait for udev To Complete Device Initialization
```
Even a minimal configuration with just this:
```
  networking.wireless.networks.<ssid>.psk = <psk>;
```
as the only network-relevant config displays the same behavior.

I got the same delay + message while booting a recent nixos-minimal-20.09 iso.

In addition to the delay, with `networking.useNetworkd = true;`, the wireless interface **is never configured at all** it seems.

I haven't yet tried with nixos-unstable.

Reverting 645b8a3749d683181736c7ced2a77a5bcd01942a fixes the issue.

Ping @rnhmjoj @doronbehar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107341
