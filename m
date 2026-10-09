From: "unknownterritory" <unknownterritory@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NVIDIA v495.x driver spamming dbus-messages
Date: Fri, 09 Oct 2026 00:31:40 +0000
Message-ID: <163294.c6071786713@nixpkgs.nixlore.dev>
In-Reply-To: <163294@nixpkgs.nixlore.dev>
References: <163294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163294#issuecomment-6071786713
X-GitHub-Login: unknownterritory
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still present on driver **580.173.02** (Pop!_OS 22.04, kernel 7.1.1-76070101, RTX 3070 Laptop) — and on dbus-broker systems this is far worse than log spam: it kills every Chromium/Electron app on the box.

Measured here with `busctl --system monitor` (30 s window, 2026-10-08):

* 394 of 480 messages (82%) were `nvidia.powerd.datapacket . AutoflDatapacket` → path `/nvidia/powerd/datapacket`, destination `nvidia.powerd.server`.
* ~6.5 calls/s **per GPU client**. The sender is simply whichever process has the NVIDIA GL stack loaded — the packet is generated inside `libnvidia-glcore` / `libnvidia-eglcore` / `libnvidia-fbc`, so gnome-shell, browsers and Electron apps all send it. Total rate therefore scales with the number of GPU clients (steady 15–70/s observed on this machine; ~95% of all system-bus traffic).
* `nvidia-powerd` **reads none of it**: `rchar` grew by only 160 bytes in 20 s while 252 calls were addressed to it, while it logged `INFO: AutoFL not supported or disabled in current config` and `ERROR! Client (presumably SBIOS) has requested to disable Dynamic Boost DC controller`.

Consequence on dbus-broker (per-UID quota, `--max-bytes 536870912`): the undelivered messages are charged to the **sending** user, so once that UID passes 512 MiB the broker disconnects that user's connections:

```
dbus-broker[836]: UID 1000 exceeded its 'bytes' quota on UID 1000.
dbus-broker[836]: Peer :1.178 is being disconnected as it does not have the resources to receive a signal it subscribed to.
brave-browser[346782]: FATAL:dbus/bus.cc:1245] D-Bus connection was disconnected. Aborting.
obsidian[682083]:      FATAL:dbus/bus.cc:1248] D-Bus connection was disconnected. Aborting.
```

i.e. every Chromium/Electron app aborts by design and GNOME Shell is restarted, which looks like the desktop randomly losing half its windows. Two such incidents here (Oct 7 18:36, Oct 8 15:47), each after hours of accumulation — `dispatched` counters for the affected boots were 1.1M and 2.3M messages versus 26k–62k on quiet ones.

Local workaround that stops it outright: `systemctl stop nvidia-powerd` (then `disable`). The client libraries track `NameOwnerChanged` for `nvidia.powerd.server`, so traffic drops to ~0 — measured 15.7/s → ~3/s, `AutoflDatapacket` → 0. Costs nothing here because the SBIOS has already disabled the DC controller. The black-hole trick in the thread above also keeps the queue from filling, but leaves the traffic flowing.

Related reports of the daemon itself being broken/stalled: pop-os/pop#4073 ("nvidia-powerd RM write-lock never released post-boot"), void-linux/void-packages#50054 (daemon non-functional in driver versions newer than 535.154.05), ublue-os/bazzite#4384.
