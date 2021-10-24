From: "from-nibly" <from-nibly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AX200 Bluetooth doesn't work on NixOS
Date: Sun, 24 Oct 2021 17:15:07 +0000
Message-ID: <93452.c950360674@nixpkgs.nixlore.dev>
In-Reply-To: <93452@nixpkgs.nixlore.dev>
References: <93452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93452#issuecomment-950360674
X-GitHub-Login: from-nibly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having this same issue. I've tried a bunch of different things in my config. (no idea what I am doing).

running on "21.05"

I have the following (i think this is all that's relevant).

```nix
{
  hardware.bluetooth.enable = true;
  hardware.enableAllFirmware = true;
  hardware.enableRedistributableFirmware = true;

  boot.kernelModules = [ "btqca" "btusb" "hci_qca" "hci_uart" "sg" "btintel" ];

  sound.enable = true;
  hardware.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
    media-session.config.bluez-monitor.rules = [
    {
      # Matches all cards
      matches = [ { "device.name" = "~bluez_card.*"; } ];
      actions = {
        "update-props" = {
          "bluez5.reconnect-profiles" = [ "hfp_hf" "hsp_hs" "a2dp_sink" ];
          # mSBC is not expected to work on all headset + adapter combinations.
          "bluez5.msbc-support" = true;
          # SBC-XQ is not expected to work on all headset + adapter combinations.
          "bluez5.sbc-xq-support" = true;
        };
      };
    }
    {
      matches = [
        # Matches all sources
        { "node.name" = "~bluez_input.*"; }
        # Matches all outputs
        { "node.name" = "~bluez_output.*"; }
      ];
      actions = {
          "node.pause-on-idle" = false;
        };
      }
    ];
  };
}
```
This is the various output I am getting

`sudo systemctl status bluetooth`
```
ct 24 10:57:34 nixos-rip systemd[1]: Starting Bluetooth service...
Oct 24 10:57:34 nixos-rip bluetoothd[1390]: Bluetooth daemon 5.58
Oct 24 10:57:34 nixos-rip bluetoothd[1390]: src/main.c:check_config() Unknown group Controller in /etc/bluetooth/main.co>
Oct 24 10:57:34 nixos-rip systemd[1]: Started Bluetooth service.
Oct 24 10:57:34 nixos-rip bluetoothd[1390]: Starting SDP server
Oct 24 10:57:34 nixos-rip bluetoothd[1390]: Bluetooth management interface 1.18 initialized
```
`dmesg | grep -i bluetooth`
```
[    3.058883] Bluetooth: Core ver 2.22
[    3.058892] Bluetooth: HCI device and connection manager initialized
[    3.058895] Bluetooth: HCI socket layer initialized
[    3.058896] Bluetooth: L2CAP socket layer initialized
[    3.058898] Bluetooth: SCO socket layer initialized
[    3.068812] Bluetooth: HCI UART driver ver 2.3
[    3.068813] Bluetooth: HCI UART protocol H4 registered
[    3.068814] Bluetooth: HCI UART protocol BCSP registered
[    3.068818] Bluetooth: HCI UART protocol LL registered
[    7.180369] Bluetooth: BNEP (Ethernet Emulation) ver 1.3
[    7.180373] Bluetooth: BNEP socket layer initialized
```

`lspci | grep -i ax200`
```
08:00.0 Network controller: Intel Corporation Wi-Fi 6 AX200 (rev 1a)
```
grepping for `-i blue` in both `lspci` and `lsusb` results in no output.

I'm running gnome. and the bluetooth menu in the top right is not present. In the settings window the bluetooth toggle is grayed out.

Also Note: Wifi is working just fine for me. It's only bluetooth that seems to be broken.
