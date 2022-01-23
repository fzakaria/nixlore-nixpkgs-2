From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.6.1 -> 1.7
Date: Sun, 23 Jan 2022 19:22:50 +0000
Message-ID: <151902.c1019550461@nixpkgs.nixlore.dev>
In-Reply-To: <151902@nixpkgs.nixlore.dev>
References: <151902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151902#issuecomment-1019550461
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we want to keep 1.6 around for the time being to accommodate Electron
users?

That's the question. I've written about it in https://github.com/NixOS/nixpkgs/pull/151902#issuecomment-1013887127 but there were not replies. I don't feel that it's necessary (we already provide override mechanics) and if we'd add one we'd also need `programs.sway.package` to make it usable without an overlay (and if users could figure out that they need to downgrade Sway to fix Electron they could very likely also do so via an overlay). And the biggest reason against it is that apparently the Wayland support of Electron 16 is also broken since 16.0.6 (or 16.0.5). At least I noticed that with Signal-Desktop and other Linux distributions are affected as well: https://github.com/NixOS/nixpkgs/pull/154003/commits/e06082eda06ee586de17e0a060e8cd0eddd20c69. That should theoretically affect more Electron apps soon.

Anyway, I'm not objecting if someone thinks that having `sway_1_6` would help (edit: although I would appreciate a draft or suggestion for an implementation as there are multiple approaches - using overrides would produce the smallest diff - alternatively we could also revisit this topic later, if necessary).
