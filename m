From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Problems with wireshark package
Date: Fri, 21 Apr 2023 22:06:25 +0000
Message-ID: <227512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227512
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Warning during build of wireshark.nix

### Steps To Reproduce
Steps to reproduce the behavior:
1. add entries to `/etc/nixos/configuration.nix`
1a. `programs.wireshark.enable = true;`
1b. ```
     enviroment.systemPackages = with pkgs; [
         wireshark
      ];```
1c. ```users.user.nix = {
          extraGroups = [ "wireshark" ]
          ];
      };```
2. Rebuild config by `sudo nixos-rebuild switch`
3. Warnings during build:
```
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/bin/sharkd' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/bin/sharkd'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/bin/dumpcap' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/bin/dumpcap'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/bin/randpkt' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/bin/randpkt'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/bin/mergecap' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/bin/mergecap'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/bin/captype' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/bin/captype'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/bin/reordercap' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/bin/reordercap'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/bin/idl2wrs' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/bin/idl2wrs'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/bin/capinfos' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/bin/capinfos'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/bin/rawshark' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/bin/rawshark'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/bin/tshark' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/bin/tshark'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/bin/editcap' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/bin/editcap'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/bin/text2pcap' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/bin/text2pcap'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/share/wireshark/profiles/Bluetooth/colorfilters' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/share/wireshark/profiles/Bluetooth/colorfilters'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/share/wireshark/profiles/Bluetooth/preferences' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/share/wireshark/profiles/Bluetooth/preferences'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/share/wireshark/profiles/Classic/colorfilters' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/share/wireshark/profiles/Classic/colorfilters'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/share/wireshark/profiles/No Reassembly/preferences' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/share/wireshark/profiles/No Reassembly/preferences'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/share/wireshark/dftest.html' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/share/wireshark/dftest.html'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/share/wireshark/gpl-2.0-standalone.html' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/share/wireshark/gpl-2.0-standalone.html'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/share/wireshark/services' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/share/wireshark/services'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/share/wireshark/COPYING' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/share/wireshark/COPYING'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/share/wireshark/randpktdump.html' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/share/wireshark/randpktdump.html'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/share/wireshark/mergecap.html' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/share/wireshark/mergecap.html'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/share/wireshark/editcap.html' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/share/wireshark/editcap.html'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/share/wireshark/etwdump.html' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/share/wireshark/etwdump.html'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/share/wireshark/dfilter_macros' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/share/wireshark/dfilter_macros'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/share/wireshark/colorfilters' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/share/wireshark/colorfilters'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/share/wireshark/init.lua' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/share/wireshark/init.lua'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/share/wireshark/captype.html' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/share/wireshark/captype.html'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/share/wireshark/ciscodump.html' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/share/wireshark/ciscodump.html'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/share/wireshark/enterprises.tsv' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/share/wireshark/enterprises.tsv'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/share/wireshark/capinfos.html' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/share/wireshark/capinfos.html'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/share/wireshark/udpdump.html' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/share/wireshark/udpdump.html'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/share/wireshark/pdml2html.xsl' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/share/wireshark/pdml2html.xsl'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/share/wireshark/AUTHORS-SHORT' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/share/wireshark/AUTHORS-SHORT'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/share/wireshark/reordercap.html' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/share/wireshark/reordercap.html'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/share/wireshark/extcap.html' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/share/wireshark/extcap.html'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/share/wireshark/dtds/xcap-error.dtd' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/share/wireshark/dtds/xcap-error.dtd'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/share/wireshark/dtds/presence.dtd' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/share/wireshark/dtds/presence.dtd'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/share/wireshark/dtds/smil.dtd' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/share/wireshark/dtds/smil.dtd'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/share/wireshark/dtds/itunes.dtd' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/share/wireshark/dtds/itunes.dtd'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/share/wireshark/dtds/watcherinfo.dtd' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/share/wireshark/dtds/watcherinfo.dtd'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/lib/libwsutil.so.14.0.0' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/lib/libwsutil.so.14.0.0'
warning: collision between `/nix/store/9i2xsyp3lv3yg930190qwwqgcw5vgirc-wireshark-cli-4.0.4/lib/libwiretap.so.13' and `/nix/store/swqi4bagm3xir4k8bqk3qaqnnydzcrhb-wireshark-qt-4.0.4/lib/libwiretap.so.13'

```
### Expected behavior
No collision warning during build

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
[nix@nixos:~] nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.104, NixOS, 22.11 (Raccoon), 22.11.3810.3d302c67ab8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - channels(nix): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Looks like every file has collision  (wireshark-cli <-> wireshark-qt)
I can't paste all warning due limit of post characters

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227512
