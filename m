From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: add wrapGAppsHook fixing open/save GUI
Date: Sun, 28 Nov 2021 06:58:29 +0000
Message-ID: <147592.c980850675@nixpkgs.nixlore.dev>
In-Reply-To: <147592@nixpkgs.nixlore.dev>
References: <147592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147592#issuecomment-980850675
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Qt uses GTK internally on some systems and GTK file chooser requires GSettings schemas installed, which `wrapGAppsHook` fixes by adding them to `XDG_DATA_DIRS` using wrapper.

That's nice to know: my intuition was just "oh this doesn't work and it complains about GSomething, I guess I need the GSomething hook"

> What exactly happened when wireshark crashed?

```
[nix-shell:~]$ wireshark
(wireshark:779025): GLib-GIO-ERROR **: 08:56:45.314: No GSettings schemas are installed on the system
Trace/breakpoint trap (core dumped)
```
