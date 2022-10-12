From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 28.0.3 (additional to 27.x)
Date: Wed, 12 Oct 2022 12:36:34 +0000
Message-ID: <194578.c1276096838@nixpkgs.nixlore.dev>
In-Reply-To: <194578@nixpkgs.nixlore.dev>
References: <194578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194578#issuecomment-1276096838
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

obs-studio looks good; plugin status (nix build .#obs-studio-plugins.*name*):

https://obsproject.com/kb/obs-studio-28-plugin-compatibility

- [ ] looking-glass-obs: builds, do not have the hardware to test
- [x] obs-backgroundremoval: builds with https://github.com/raphaelr/nixpkgs/commit/obs-backgroundremoval - works
- [x] obs-gstreamer: works
- [x] obs-hyperion: https://github.com/NixOS/nixpkgs/pull/190721
- [x] obs-move-transition: https://github.com/NixOS/nixpkgs/pull/195051
- [x] obs-multi-rtmp: builds with https://github.com/raphaelr/nixpkgs/commit/obs-multi-rtmp, difficult to test
- [x] obs-ndi: [not compatible yet](https://github.com/Palakis/obs-ndi/issues/745)
- [x] obs-nvfbc: build failure - [upstream says the plugin will stay incompatible](https://gitlab.com/fzwoch/obs-nvfbc#obs-nvfbc) due to technical limitations
- [x] obs-pipewire-audio-capture: https://github.com/NixOS/nixpkgs/pull/195024
- [x] obs-vkcapture: works (`obs-gamecapture vkcube`, for future testers: need to symlink `./result/share/vulkan/implicit_layer.d` to `~/.local/share/vulkan/implicit_layer.d`)
- [x] obs-websocket: removed
- [x] wlrobs: https://github.com/NixOS/nixpkgs/pull/195029

This is just an overview of the current status, not neccessarily a "this MUST be fixed" list.
