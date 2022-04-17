From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: wrap pipewire-pulse with pulseaudio
Date: Sun, 17 Apr 2022 08:26:33 +0000
Message-ID: <165125.c1100830655@nixpkgs.nixlore.dev>
In-Reply-To: <165125@nixpkgs.nixlore.dev>
References: <165125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165125#issuecomment-1100830655
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first part of this comment is probably off-topic for this PR, but in case someone else runs into the same issue, here it goes.

---

I ran into random freezes in applications using pipewire-pulse - such as firefox stalling in all windows when opening a tab that tries to play/record sound. I also saw the

```
pipewire-pulse[1413]: execvp error 'pactl': No such file or directory
```

error here, and when disabling the socket (via `systemctl --user stop pipewire-pulse.socket`) it didn't freeze.  

I thought I was having the same issue. I gave this PR (cherry-picked into current master) a spin, it didn't improve things. I still had freezing windows.

In my case, in the end it could have been an unreachable bluetooth device. `pipewire.service` was logging lines like:

> pw.link: 0x5589c7760db0: one of the nodes is in error out:suspended in:error

I removed the device via `bluetoothctl`, restarted `wireplumber` and restarted `pipewire-pulse.socket`. The issue is gone!

---

As for this PR, I'm not sure this is the right way forward. We shouldn't hardcode some PATH into the binary. If we want to do something like this, we probably want to add a `systemd.user.services.pipewire-pulse.path = [ pkgs.pulseaudio ];` to `nixos/modules/services/desktops/pipewire/pipewire.nix`, rather than patching a random pulseaudio path into the pipewire application output.

On another note, as we're the ones creating the `pactl` line in the config, [this comment](https://gitlab.freedesktop.org/pipewire/pipewire/-/issues/1969#note_1205730 suggest) suggests it is possible to specify an absolute path to `pactl` in the config. So we could also do that.
