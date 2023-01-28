From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager fails to connect to enterprise network
Date: Sat, 28 Jan 2023 12:34:14 +0000
Message-ID: <193646.c1407389743@nixpkgs.nixlore.dev>
In-Reply-To: <193646@nixpkgs.nixlore.dev>
References: <193646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193646#issuecomment-1407389743
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well it is somewhat related since my issue is "NetworkManager fails to connect to enterprise network" and it is due to OpenSSL security (or rather my university WiFi using unsecure protocols, but that is harder to change).
I found a solution thank to https://unix.stackexchange.com/a/561516/558468
So in NixOS I implemented as:
- a configuration file (e.g. /etc/wpa_supplicant/wpa_supplicant.conf) which contains:
```
openssl_ciphers=DEFAULT@SECLEVEL=0
```
- in configuration.nix:
```
systemd.services.wpa_supplicant.serviceConfig.ExecStart = [
    ""
    "${pkgs.wpa_supplicant}/sbin/wpa_supplicant -u -i wlan0 -c /etc/wpa_supplicant/wpa_supplicant.conf -N -i wlp82s0 -c /etc/wpa_supplicant/wpa_supplicant.conf"
  ];
```
Now I can connect to WiFi.

EDIT: If anyone runs into the same situation, below is the solution I use for my own configuration. Please be aware that this will remove all security check on all wifi interfaces and set the security level to 0. I think a better solution would be to implement Ubuntu’s patch to wpa_supplicant. However if you decide that you want to be able to connect to unsafe network even though you understand the security concern, here is my local workaround:
configuration.nix
```
  # fix for unsafe entreprise wifi connection
systemd.services.wpa_supplicant = {
    serviceConfig.ExecStart = [
      ""
      "/etc/nixos/wpa_supplicant.sh"
    ];
    path = with pkgs; [bash libnotify wirelesstools wpa_supplicant];
  };
# detect wlan devices changes
  services.udev.extraRules = " ''
  ENV{DEVTYPE}==\"wlan\", ACTION==\"remove\", RUN+=\"${pkgs.systemd}/bin/systemctl restart wpa_supplicant && ${pkgs.systemd}/bin/systemctl restart NetworkManager\"
  ENV{DEVTYPE}==\"wlan\", ACTION==\"add\", RUN+=\"${pkgs.systemd}/bin/systemctl restart wpa_supplicant && ${pkgs.systemd}/bin/systemctl restart NetworkManager\"
  '' ";
```
wpa_supplicant.sh
```
#!/usr/bin/env bash

COMMAND="wpa_supplicant -u"

for dev in `ls /sys/class/net`; do
    [ -d "/sys/class/net/$dev/wireless" ] && COMMAND="${COMMAND} -i ${dev} -c /etc/nixos/wpa_supplicant.conf -N"
done

${COMMAND::-3}
```
wpa_supplicant.conf
```
openssl_ciphers=DEFAULT@SECLEVEL=0
```

EDIT2: a better solution is already in the wpa_supplicant upstream repo https://github.com/NixOS/nixpkgs/pull/219390
