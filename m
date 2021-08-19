From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] config.hardware.onlykey: update the udev rules for onlykey
Date: Thu, 19 Aug 2021 02:23:51 +0000
Message-ID: <124815.c901558654@nixpkgs.nixlore.dev>
In-Reply-To: <124815@nixpkgs.nixlore.dev>
References: <124815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124815#issuecomment-901558654
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kalbasit If my configuration contains `hardware.onlykey.enable = true;` and it compiles, why would the udev rules not exist? (`lib.mkForce true` did not help either)
> 
> ```
> $ rg "onlykey" /etc/nixos/configuration.nix                                                                      
> 67:  hardware.onlykey.enable = true;
> 280:    onlykey-cli
> $ ls /etc/udev/rules.d/                                                                                          
> 00-path.rules                         77-mm-foxconn-port-types.rules            80-udisks2.rules
> 01-md-raid-creating.rules             77-mm-haier-port-types.rules              84-nm-drivers.rules
> 10-dm.rules                           77-mm-huawei-net-port-types.rules         85-nm-unmanaged.rules
> 11-dm-lvm.rules                       77-mm-longcheer-port-types.rules          85-regulatory.rules
> 13-dm-disk.rules                      77-mm-mtk-port-types.rules                85-tlp-rdw.rules
> 51-android.rules                      77-mm-nokia-port-types.rules              85-tlp.rules
> 60-steam-input.rules                  77-mm-pcmcia-device-blacklist.rules       90-alsa-restore.rules
> 60-steam-vr.rules                     77-mm-quectel-port-types.rules            90-libinput-fuzz-override.rules
> 63-md-raid-arrays.rules               77-mm-sierra.rules                        90-nm-thunderbolt.rules
> 64-md-raid-assembly.rules             77-mm-simtech-port-types.rules            90-pipewire-alsa.rules
> 69-bcache.rules                       77-mm-telit-port-types.rules              90-pulseaudio.rules
> 69-dm-lvm-metad.rules                 77-mm-tplink-port-types.rules             95-dm-notify.rules
> 69-md-clustered-confirm-device.rules  77-mm-ublox-port-types.rules              95-upower-csr.rules
> 77-mm-broadmobi-port-types.rules      77-mm-usb-device-blacklist.rules          95-upower-hidpp.rules
> 77-mm-cinterion-port-types.rules      77-mm-usb-serial-adapters-greylist.rules  95-upower-hid.rules
> 77-mm-dell-port-types.rules           77-mm-x22x-port-types.rules               95-upower-wup.rules
> 77-mm-dlink-port-types.rules          77-mm-zte-port-types.rules                98-ipv6-privacy-extensions.rules
> 77-mm-ericsson-mbm.rules              80-libinput-device-groups.rules           99-ipv6-privacy-extensions.rules
> 77-mm-fibocom-port-types.rules        80-mm-candidate.rules                     99-local.rules
> $ rg --ignore-case "OnlyKey" /etc/udev/rules.d/ #empty
> ```

Sorry for the delay in my reply. It works for me:

```
❯ grep 1d50 /etc/udev/rules.d/99-local.rules                                                                                            
ATTRS{idVendor}=="1d50", ATTRS{idProduct}=="60fc", ENV{ID_MM_DEVICE_IGNORE}="1"
ATTRS{idVendor}=="1d50", ATTRS{idProduct}=="60fc", ENV{MTP_NO_PROBE}="1"
SUBSYSTEMS=="usb", ATTRS{idVendor}=="1d50", ATTRS{idProduct}=="60fc", MODE:="0666"
KERNEL=="ttyACM*", ATTRS{idVendor}=="1d50", ATTRS{idProduct}=="60fc", MODE:="0666"
```
