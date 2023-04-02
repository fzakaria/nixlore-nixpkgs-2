From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: using a newer mesa version for drivers crashes DEs under wayland
Date: Sun, 02 Apr 2023 23:17:29 +0000
Message-ID: <223729.c1493464564@nixpkgs.nixlore.dev>
In-Reply-To: <223729@nixpkgs.nixlore.dev>
References: <223729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223729#issuecomment-1493464564
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just stream-of-consciousness'ing our findings in a Matrix channel with @K900.

Symptoms: When GDM starts, the display goes to sleep. I can switch VTs, but once I switch back to the GDM VT, the existing image remains and nothing happens. It *is* responsive though. I can pretend as though it's visible and use the keyboard to log in. When I do, the image on the screen remains frozen, but the sessions is successfully running invisibly.

Gnome Shell seems to be saying this:

```
Apr 02 13:30:46 jace .gnome-shell-wr[3962]: Running GNOME Shell (using mutter 43.3) as a Wayland display server
Apr 02 13:30:46 jace .gnome-shell-wr[3962]: Device '/dev/dri/card0' prefers shadow buffer
Apr 02 13:30:46 jace .gnome-shell-wr[3962]: Added device '/dev/dri/card0' (amdgpu) using atomic mode setting.
Apr 02 13:30:46 jace .gnome-shell-wr[3962]: Device '/dev/dri/card1' prefers shadow buffer
Apr 02 13:30:46 jace .gnome-shell-wr[3962]: Added device '/dev/dri/card1' (amdgpu) using atomic mode setting.
Apr 02 13:30:46 jace .gnome-shell-wr[3962]: Created gbm renderer for '/dev/dri/card0'
Apr 02 13:30:46 jace .gnome-shell-wr[3962]: Created gbm renderer for '/dev/dri/card1'
Apr 02 13:30:46 jace .gnome-shell-wr[3962]: Boot VGA GPU /dev/dri/card0 selected as primary
Apr 02 13:30:46 jace .gnome-shell-wr[3962]: Failed to allocate onscreen framebuffer for /dev/dri/card0: EGL failed to allocate resources for the requested operation.
```

Setting `services.xserver.displayManager.gdm.wayland = false;` gets me to a working desktop though.

We found [this](https://gitlab.freedesktop.org/mesa/mesa/-/issues/8729).

Tried [this](https://gitlab.freedesktop.org/mesa/mesa/-/commit/9c90deefb2356c970520a404375b0e1796df1535) from [here](https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/22170) to fix it. No luck. Same behavior.

Sway worked fine.

[This might be related](https://gitlab.freedesktop.org/mesa/mesa/-/issues/8431).

We wanted to try with `MUTTER_DEBUG_SEND_KMS_MODIFIERS=0`, but couldn't figure out how to get the environment variable passed into the `gnome-shell` process. `systemd.services.display-manager.environment` didn't do it, `services.xserver.displayManager.setupCommands` didn't do it, and `services.xserver.displayManager.job.environment` didn't do it.

Rebuilding the world with an overlay that sets `mesa = final.mesa_23;` *does* result in a working desktop though, so there must be some incompatibility between mesa 22 libs and mesa 23 drivers.
