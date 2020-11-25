From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.15 -> 0.3.16
Date: Wed, 25 Nov 2020 14:57:22 +0000
Message-ID: <104553.c733757050@nixpkgs.nixlore.dev>
In-Reply-To: <104553@nixpkgs.nixlore.dev>
References: <104553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104553#issuecomment-733757050
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the pulse server does not seem to work for me in a VM.

On startup:
```
Nov 25 22:48:15 nixos pipewire-media-session[1146]: could not make thread realtime: No such file or directory
Nov 25 22:48:16 nixos pipewire-pulse[961]: pulse-server 0x5107c0: [GNOME Shell Volume Control] ERROR command:27 (GET_CLIENT_INFO) tag:13 error:5 (No such file or directory)
Nov 25 22:48:16 nixos pipewire-pulse[961]: pulse-server 0x5107c0: [GNOME Shell Volume Control] ERROR command:88 (GET_CARD_INFO) tag:14 error:5 (No such file or directory)
```
On playing music
```
Nov 25 22:50:06 nixos pipewire-pulse[961]: Failed to mlock memory 0x7fd93c124000 32832: This is not a problem but for best performance, consider increasing RLIMIT_MEMLOCK
Nov 25 22:50:06 nixos pipewire[1124]: (alsa_output.pci-0000:00:09.0.analog-stereo-38) XRun! count:1 time:131709585 delay:76551 max:76551
Nov 25 22:50:07 nixos pipewire-pulse[961]: pulse-server 0x580030: [Music] ERROR command:14 (GET_PLAYBACK_LATENCY) tag:22 error:5 (No such file or directory)
Nov 25 22:50:07 nixos pipewire[1124]: alsa-pcm 0x9a1988: snd_pcm_avail after recover: Broken pipe
Nov 25 22:50:07 nixos pipewire-pulse[961]: core 0x591060: proxy 0x591060 id:0: bound:-1 seq:146 res:-22 (Invalid argument) msg:"unknown resource 30 op:2"
Nov 25 22:50:07 nixos pipewire-pulse[961]: core 0x591060: proxy 0x591060 id:0: bound:-1 seq:148 res:-22 (Invalid argument) msg:"unknown resource 30 op:2"
Nov 25 22:50:07 nixos pipewire-pulse[961]: core 0x5134a0: proxy 0x5134a0 id:0: bound:-1 seq:130 res:-22 (Invalid argument) msg:"unknown resource 29 op:2"
Nov 25 22:50:07 nixos pipewire-pulse[961]: core 0x5134a0: proxy 0x5134a0 id:0: bound:-1 seq:132 res:-22 (Invalid argument) msg:"unknown resource 29 op:2"
Nov 25 22:50:07 nixos pipewire-media-session[1146]: core 0x157b600: proxy 0x157b600 id:0: bound:-1 seq:238 res:-22 (Invalid argument) msg:"unknown resource 51 op:2"
Nov 25 22:50:07 nixos pipewire-media-session[1146]: error id:0 seq:238 res:-22 (Invalid argument): unknown resource 51 op:2
Nov 25 22:50:07 nixos pipewire-media-session[1146]: core 0x157b600: proxy 0x157b600 id:0: bound:-1 seq:240 res:-22 (Invalid argument) msg:"unknown resource 51 op:2"
Nov 25 22:50:07 nixos pipewire-media-session[1146]: error id:0 seq:240 res:-22 (Invalid argument): unknown resource 51 op:2
Nov 25 22:50:07 nixos pipewire-pulse[961]: core 0x53c590: proxy 0x53c590 id:0: bound:-1 seq:122 res:-22 (Invalid argument) msg:"unknown resource 29 op:2"
Nov 25 22:50:07 nixos pipewire-pulse[961]: core 0x53c590: proxy 0x53c590 id:0: bound:-1 seq:124 res:-22 (Invalid argument) msg:"unknown resource 29 op:2"
Nov 25 22:50:07 nixos pipewire-pulse[961]: pulse-server 0x5398b0: [GNOME Volume Control Media Keys] ERROR command:29 (GET_SINK_INPUT_INFO) tag:20 error:5 (No such file or directory)
Nov 25 22:50:07 nixos pipewire[1124]: alsa-pcm 0x9a1988: snd_pcm_avail after recover: Broken pipe
Nov 25 22:50:07 nixos pipewire[1124]: 3 events suppressed
Nov 25 22:50:07 nixos pipewire[1124]: (alsa_output.pci-0000:00:09.0.analog-stereo-38) XRun! count:5 time:132283432 delay:8622 max:303724
Nov 25 22:50:07 nixos pipewire[1124]: alsa-pcm 0x9a1988: snd_pcm_avail after recover: Broken pipe
Nov 25 22:50:07 nixos pipewire[1124]: alsa-pcm 0x9a1988: snd_pcm_avail after recover: Broken pipe
Nov 25 22:50:08 nixos pipewire[1124]: alsa-pcm 0x9a1988: snd_pcm_avail after recover: Broken pipe
Nov 25 22:50:08 nixos pipewire[1124]: alsa-pcm 0x9a1988: snd_pcm_avail after recover: Broken pipe
Nov 25 22:50:09 nixos pipewire[1124]: alsa-pcm 0x9a1988: snd_pcm_avail after recover: Broken pipe
Nov 25 22:50:09 nixos pipewire[1124]: alsa-pcm 0x9a1988: snd_pcm_avail after recover: Broken pipe
Nov 25 22:50:09 nixos pipewire[1124]: 21 events suppressed
```
VM config
I ran the following command `nixos-rebuild build-vm -I nixpkgs=$HOME/Projects/nixpkgs -I nixos-config=pipewire-pulse.nix`:
```nix
{ pkgs, config, ... }: {
  environment.systemPackages = with pkgs; [
    gdb
    binutils # readelf
    file
    htop
    less
    git
    rr
    valgrind
    dfeet
  ];
  environment.enableDebugInfo = true;
  services.xserver = {
    enable = true;
    layout = "cz";
    xkbVariant = "qwerty";

    displayManager.gdm.enable = true;
    displayManager.autoLogin.enable = true;
    displayManager.autoLogin.user = "jtojnar";

    desktopManager.xterm.enable = false;
    desktopManager.gnome3.enable = true;
  };

  services.openssh.enable = true;
  hardware.pulseaudio.enable = false;
  services.pipewire.pulse.enable = true;

  users.extraUsers.jtojnar = {
    isNormalUser = true;
    uid = 1000;
    extraGroups = [ "wheel" "networkmanager" ];
    password = "";
    openssh.authorizedKeys.keys = ["ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQDYbOlZydfRRCGCT08wdtPcpfSrgxMc6weDx3NcWrnMpVgxnMs3HozzkaS/hbcZUocn7XbCOyaxEd1O8Fuaw4JXpUBcMetpPXkQC+bZHQ3YsZZyzVgCXFPRF88QQj0nR7YVE1AeAifjk3TCODstTxit868V1639/TVIi5y5fC0/VbYG2Lt4AadNH67bRv8YiO3iTsHQoZPKD1nxA7yANHCuw38bGTHRhsxeVD+72ThbsYSZeA9dBrzACpEdnwyXclaoyIOnKdN224tu4+4ytgH/vH/uoUfL8SmzzIDvwZ4Ba2yHhZHs5iwsVjTvLe7jjE6I1u8qY7X8ofnanfNcsmz/ jtojnar@kaiser"];
  };

  virtualisation.qemu.options = [ "-device intel-hda -device hda-duplex" ];
  virtualisation.memorySize = 2048;
  virtualisation.diskSize = 8048;
}
```
Also had to add `LD_LIBRARY_PATH=/nix/store/pqxym29swx6ydfql9ypnqcdlbck3dby8-alsa-plugins-1.2.2/lib/alsa-lib` but that might be Ubuntu specific.
