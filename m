From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `services.hostapd.radios.<name>.networks.<name>.authentication.wpaPskFile` doesn't accept path
Date: Fri, 11 Aug 2023 20:30:15 +0000
Message-ID: <248584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248584
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

trying to set [`services.hostapd.radios.<name>.networks.<name>.authentication.wpaPskFile`](https://search.nixos.org/options?channel=unstable&show=services.hostapd.radios.%3Cname%3E.networks.%3Cname%3E.authentication.wpaPskFile&from=0&size=50&sort=relevance&type=packages&query=wpaPskFile) to an actual file like so
```nix
              wpaPskFile = pkgs.writeText "pskfile" ''
                vlanid=1 00:00:00:00:00:00 justtestingwifi
              '';
```
yields the following error
```
error: A definition for option `services.hostapd.radios.wlan0.networks.wlan0-1.settings.wpa_psk_file' is not of type `atom (bool, int or string) or a list of them for duplicate keys'. Definition values:
       - In `/nix/store/63s5a8i5vsrf5wkmfzvk5hyiim24p2jr-source/nixos/modules/services/networking/hostapd.nix': <derivation pskfile>
(use '--show-trace' to show detailed location information)
```
cc @oddlama

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248584
