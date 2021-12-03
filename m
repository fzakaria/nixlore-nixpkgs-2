From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09][21.03] PRIME render offload doesn't work on latest builds
Date: Fri, 03 Dec 2021 12:59:19 +0000
Message-ID: <98942.c985498583@nixpkgs.nixlore.dev>
In-Reply-To: <98942@nixpkgs.nixlore.dev>
References: <98942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98942#issuecomment-985498583
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, after an uncountable number of conf tries, reboots, I have found a few things that might help understand the issue:

I have a Dell Inc. XPS 15 9560, with:
- Mesa Intel® HD Graphics 630 (KBL GT2) , connected to the integrated and external display
- NVIDIA GeForce GTX 1050/PCIe/SSE2, not connected to any display (muxless)

I know this hardware can work well with primus because it does on Ubuntu, both in `offload` and `sync` modes.

On NixOS, neither `sync` nor `offload` work for me however I found a few things.

with this conf:
```
services.xserver.enable = true;
services.xserver.displayManager = {
    gdm = {
      enable = true;
      wayland = true;
   };
  defaultSession = "gnome"; # means gnome-wayland
};
services.xserver.desktopManager.gnome.enable = true;
services.xserver.videoDrivers = [ "nvidia" ];
hardware.nvidia = {
    prime = {
      offload.enable = true;
      intelBusId = "PCI:0:2:0";
      nvidiaBusId = "PCI:1:0:0";
    };
  };
```

The desktop starts in X11 mode even though I explicitly asked for wayland. 
And both `nvidia-offload` and `nvidia-smi` fail with errors. The nvidia kernel module is not even loaded anyway.
Loading the nvidia module doesn't solve the issue, the only reliable way to make `nvidia-offload` work that I found, is to run `sudo nvidia-smi` once.
Then, `nvidia-smi` will run fine without sudo, but `nvidia-offload` will still not work.
To make it work, you need to `systemctl restart display-manager.service`.

However wayland still doesn't work... and it should!


First, wayland doesn't fail or anything, it's just that something, somewhere tells gnome-shell explicitly to run with X11.
To prove that wayland can indeed work with this conf, just launch gnome-shell directly from a tty:

```
dbus-run-session -- gnome-shell --display-server --wayland
```
You'll get minimal a session, but:
- wayland is working! checked in gnome-settings, and with firefox-wayland in `about:support`
- `nvidia-offload` is working too! checked with `nvidia-offload glxgears -info`

Now I would love to be able to understand and fix display-manager to make it stop forcing gnome-shell to run with X11.
Here is what I understand so far:
- lightdm has the same issue
- $XDG_SESSION_TYPE is explicity set to "X11" somewhere, and it then disables gnome-wayland because of the `ExecCondition` line in `/etc/systemd/user/org.gnome.Shell@wayland.service`:
```
[Unit]
Description=GNOME Shell on Wayland
# On wayland, force a session shutdown
OnFailure=org.gnome.Shell-disable-extensions.service gnome-session-shutdown.target
OnFailureJobMode=replace-irreversibly
CollectMode=inactive-or-failed
RefuseManualStart=on
RefuseManualStop=on

After=gnome-session-manager.target

Requisite=gnome-session-initialized.target
PartOf=gnome-session-initialized.target
Before=gnome-session-initialized.target

[Service]
Slice=session.slice
Type=notify
# NOTE: This can be replaced with ConditionEnvironment=XDG_SESSION_TYPE=%I in
#       the [Unit] section with systemd >= 246. Also, the current solution is
#       kind of painful as systemd had a bug where it retries the condition.
# Only start if the template instance matches the session type.
ExecCondition=/bin/sh -c 'test "$XDG_SESSION_TYPE" = "%I" || exit 2'
ExecStart=/nix/store/xkmhcrv4gbgzikzcjmc7ca2cc8gfhn4i-gnome-shell-41.1/bin/gnome-shell
# Exit code 1 means we are probably *not* dealing with an extension failure
SuccessExitStatus=1

# unset some environment variables that were set by the shell and won't work now that the shell is gone
ExecStopPost=-/bin/sh -c 'test "$SERVICE_RESULT" != "exec-condition" && systemctl --user unset-environment GNOME_SETUP_DISPLAY WAYLAND_DISPLAY DISPLAY XAUTHORITY'

# On wayland we cannot restart
Restart=no
# Kill any stubborn child processes after this long
TimeoutStopSec=5
```
