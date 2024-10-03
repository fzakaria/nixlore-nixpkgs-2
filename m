From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: espanso-wayland: service start failure
Date: Thu, 03 Oct 2024 15:58:20 +0000
Message-ID: <249364.c2391778771@nixpkgs.nixlore.dev>
In-Reply-To: <249364@nixpkgs.nixlore.dev>
References: <249364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249364#issuecomment-2391778771
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbek: I had a quick look at your config. I think I know at least why it is working on some of your systems under Wayland for you without the fix from this thread. You [already have another workaround](https://github.com/pbek/nixcfg/blob/fa6f6b13a4d3135353607342a0e047b6a3a85dd7/modules/mixins/espanso-latest.nix#L3-L9) for the Wayland issue in your configuration. The `espanso-fix`-solution from [my comment](https://github.com/NixOS/nixpkgs/issues/249364#issuecomment-2336599201) basically replaces the workaround from your configuration. Instead of the more lax permissions for `/dev/uinput` (which is perfectly fine for personally use on a private system) it gives the espanso binary the corresponding linux capabilities; see also the warning related to `EVDEV backend is being used, but without enabling linux capabilities` in your log.

Concerning your problem with the NVIDIA GPU: That's probably a different problem. I'd suggest to open a new issue and, if possible, somehow get a more complete log file for the failing machine via `espanso log` and/or `journalctl --user -u espanso` (not sure whether this is more verbose or not). Also `dmesg` might be interesting, maybe something's not right with the NVIDIA driver?
