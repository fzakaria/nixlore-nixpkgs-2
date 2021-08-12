From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cheese: add pipewire as a dependency
Date: Thu, 12 Aug 2021 21:35:49 +0000
Message-ID: <133656.c897984041@nixpkgs.nixlore.dev>
In-Reply-To: <133656@nixpkgs.nixlore.dev>
References: <133656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133656#issuecomment-897984041
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Huh? I do not see any pipewire support: https://gitlab.gnome.org/search?search=pipewire&group_id=8&project_id=1608&scope=&search_code=true&snippets=false&repository_ref=master&nav_source=navbar

PipeWire itself provides support for PipeWire in GStreamer-based applications using its `gst-plugin-pipewire` GStreamer plugin, located in `pkgs.pipewire.lib`. When you add `pipewire` to `buildInputs`, cheese is able to use PipeWire for video (I have confirmed this using helvum).

Now that I think about it, I'm not sure if cheese itself should directly depend on pipewire or if there's a better way to add PipeWire as a GStreamer plugin.

Using PipeWire with GStreamer is mentioned on [this](https://wiki.archlinux.org/title/PipeWire#Video) page and [this](https://wiki.archlinux.org/title/GStreamer#PipeWire) page on the Arch Wiki. PipeWire support in GStreamer-based applications is provided by the gst-plugin-pipewire plugin, and `gst-plugin-pipewire` is built as part of `pipewire.lib`.
