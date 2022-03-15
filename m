From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pipewire: 0.3.45 -> 0.3.48
Date: Tue, 15 Mar 2022 16:31:38 +0000
Message-ID: <160482.rc827182135@nixpkgs.nixlore.dev>
In-Reply-To: <160482.patch.afbb3ca9ef1a@nixpkgs.nixlore.dev>
References: <160482@nixpkgs.nixlore.dev> <160482.patch.afbb3ca9ef1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160482#discussion_r827182135
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/daemon/pipewire-pulse.conf.json b/nixos/modules/services/desktops/pipewire/daemon/pipewire-pulse.conf.json
> @@ -37,6 +39,61 @@
> [...]
> -  "context.exec": [],
> -  "stream.properties": {}
> +  "context.exec": [
> +    {
> +      "path": "pactl",
> +      "args": "load-module module-always-sink"
> +    }
> +  ],

Hi @jansol!

It looks like upstream updated the default pipewire-pulse conf in 0.3.46 to run `pactl load-module module-always-sink` on startup (which dynamically loads a fallback null sink for compatibility like PulseAudio does), but it does not look like `pactl` is in the `PATH` for pipewire-pulse and I get this in my journald logs:

```
$ journalctl --user-unit pipewire-pulse -p err -b
-- Journal begins at Tue 2021-05-25 08:52:13 EDT, ends at Mon 2022-03-14 08:37:47 EDT. --
Mar 14 07:57:04 bina pipewire-pulse[2123]: pw.conf: execvp error 'pactl': No such file or directory
```

It does not really impact my setup all that much (since it's a recoverable error and a new feature I don't use anyway), but it may become an issue for someone. I'm happy to open a PR if you'd like, but I'm not sure the correct way to approach this (e.g. remove this config line, make config have an aboslute path to pactl, add pactl to PATH in pipewire-pulse or systemd user unit, MR to upstream to make pactl path configurable, etc.)


References:

MR for pipewire fallback sink: https://gitlab.freedesktop.org/pipewire/pipewire/-/merge_requests/1159
MR for pulse `module-always-sink`: https://gitlab.freedesktop.org/pipewire/pipewire/-/merge_requests/1161
Specific commit adding `pactl` exec: https://gitlab.freedesktop.org/pipewire/pipewire/-/commit/0b40d36a14861d385a1878760906667a3a65158e
