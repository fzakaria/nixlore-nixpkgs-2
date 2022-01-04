From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.6.1 -> 1.7
Date: Tue, 04 Jan 2022 19:07:51 +0000
Message-ID: <151902.c1005094081@nixpkgs.nixlore.dev>
In-Reply-To: <151902@nixpkgs.nixlore.dev>
References: <151902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151902#issuecomment-1005094081
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Synthetica9 thanks for https://github.com/NixOS/nixpkgs/pull/151902/commits/0860d0db4f74770677011bf9c95a1d76b38ba512 but can you please drop https://github.com/NixOS/nixpkgs/pull/151902/commits/5ec09505462c098e8189b611932a8a3795c978a8? It just makes working on this PR unnecessarily annoying (I intend to squash all commits at the end btw - assuming it doesn't really help to keep some changes separate - therefore this PR should also only contain the relevant changes for the update) and doesn't belong in this PR ("destroys" the diff; feel free to reformat it after that).

> I'd like to avoid knowingly breaking things if I can avoid it.

+1, the name nixos-unstable is misleading, unfortunately. However, in this case I'm not sure yet how to proceed. One possibility would be to add `sway_1_6` and `sway_1_7` and start with `sway = sway_1_6` if necessary. However, the NixOS module intentionally doesn't offer a `package` option so this is still not that convenient (requiring e.g. an overlay).

In any case the goal should be to (eventually) update Sway to version 1.7 by default.

> The problem is that we don't build a lot of the electron apps ourselves, but grab pre-built binaries for them, so it would be difficult to patch those.

Agreed, the current status sucks for Electron users... :o

> Would also be possible to fix this from wlroots perhaps?

I don't think they could apply a good workaround (without downgrading the supported `wl_outputs` version for all applications). I haven't looked at the details though. But given that they're aware of it and the wlroots bug report got closed (https://gitlab.freedesktop.org/wlroots/wlroots/-/issues/3344#note_1189198) I don't think there's any interest in a workaround (understandably).

I think the better option would be to try to get the Chromium patches backported to older releases and Electron (ideally that would already be happening as this should affect other Wayland compositors soon as well, I guess).
