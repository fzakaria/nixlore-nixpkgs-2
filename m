From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Fri, 11 Sep 2020 15:29:19 +0000
Message-ID: <93725.c691163190@nixpkgs.nixlore.dev>
In-Reply-To: <93725@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#issuecomment-691163190
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad, it seems I wasn't up-to-date on that part.

I'm trying pipewire with this:

```nix
  hardware.pulseaudio.enable = false;
  services.pipewire = {
    enable = true;
    pulse.enable = true;
    alsa.enable = true;
  };
```

and I don't see any output devices in `pavucontrol`.

```
❯ journalctl --user -b -u pipewire
-- Logs begin at Mon 2020-08-10 19:08:50 EDT, end at Fri 2020-09-11 11:21:41 EDT. --
sep 11 07:20:39 desktop systemd[1994]: Started Multimedia Service.
sep 11 07:20:39 desktop pipewire[2189]: [W][000000024.958623][module-rtkit.c:499 idle_func()] could not make thread realtime: No such file or directory
sep 11 11:20:55 desktop pipewire[2191]: [E][000000039.181170][bluez5-dbus.c:1436 get_managed_objects_reply()] GetManagedObjects() failed: org.freedesktop.DBus.Error.TimedOut
```


here's the log if I try to play something in vlc:

```
sep 11 11:25:43 desktop pipewire[2191]: [W][000000327.701642][policy-node.c:549 rescan_node()] no node found for 43
sep 11 11:25:43 desktop pipewire[2191]: [W][000000327.713532][policy-node.c:549 rescan_node()] no node found for 43
sep 11 11:25:43 desktop pipewire[2191]: [W][000000327.721438][policy-node.c:549 rescan_node()] no node found for 43
sep 11 11:25:43 desktop pipewire[2191]: [W][000000327.727064][policy-node.c:549 rescan_node()] no node found for 43
sep 11 11:25:43 desktop pipewire[2191]: [W][000000327.742179][policy-node.c:549 rescan_node()] no node found for 43
sep 11 11:25:43 desktop pipewire[2191]: [W][000000327.750910][policy-node.c:549 rescan_node()] no node found for 43
sep 11 11:25:43 desktop pipewire[2191]: [W][000000327.760771][policy-node.c:549 rescan_node()] no node found for 43
sep 11 11:25:43 desktop pipewire[2191]: [W][000000327.769598][policy-node.c:549 rescan_node()] no node found for 43
sep 11 11:25:43 desktop pipewire[2191]: [W][000000327.775374][policy-node.c:549 rescan_node()] no node found for 43
sep 11 11:25:43 desktop pipewire[2191]: [W][000000327.780103][policy-node.c:549 rescan_node()] no node found for 43
sep 11 11:25:43 desktop pipewire[2189]: [E][000000327.782795][private.h:241 pw_core_resource_errorv()] resource 0x15aadc0: id:32 seq:129 res:-2 (No such file or directory) msg:"no global 43"
sep 11 11:25:43 desktop pipewire[2189]: [E][000000327.783110][private.h:241 pw_core_resource_errorv()] resource 0x15aadc0: id:0 seq:131 res:-22 (Invalid argument) msg:"unknown resource 32 op:7"
sep 11 11:25:43 desktop pipewire[2189]: [E][000000327.783179][private.h:241 pw_core_resource_errorv()] resource 0x15aadc0: id:33 seq:132 res:-2 (No such file or directory) msg:"no global 43"
sep 11 11:25:43 desktop pipewire[2191]: [W][000000327.786492][policy-node.c:549 rescan_node()] no node found for 43
sep 11 11:25:43 desktop pipewire[2191]: [W][000000327.789964][policy-node.c:549 rescan_node()] no node found for 43
sep 11 11:25:43 desktop pipewire[2191]: [W][000000327.793158][policy-node.c:549 rescan_node()] no node found for 43
sep 11 11:25:43 desktop pipewire[2191]: [W][000000327.797835][policy-node.c:549 rescan_node()] no node found for 43
sep 11 11:25:43 desktop pipewire[2191]: [W][000000327.801226][policy-node.c:549 rescan_node()] no node found for 43
sep 11 11:25:43 desktop pipewire[2189]: [E][000000327.804737][private.h:241 pw_core_resource_errorv()] resource 0x15aadc0: id:0 seq:134 res:-22 (Invalid argument) msg:"unknown resource 33 op:7"
sep 11 11:25:43 desktop pipewire[2191]: [W][000000327.805068][policy-node.c:549 rescan_node()] no node found for 43
sep 11 11:25:43 desktop pipewire[2191]: [W][000000327.808834][policy-node.c:549 rescan_node()] no node found for 43
sep 11 11:25:43 desktop pipewire[2191]: [W][000000327.812451][policy-node.c:549 rescan_node()] no node found for 43
sep 11 11:25:43 desktop pipewire[2191]: [W][000000327.817605][policy-node.c:549 rescan_node()] no node found for 43
[...]
```

I didn't use `apulse` at all for any of those commands.
