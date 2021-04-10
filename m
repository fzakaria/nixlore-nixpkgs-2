From: "f4814" <f4814@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/quake3-server: Init
Date: Sat, 10 Apr 2021 14:21:08 +0000
Message-ID: <111951.c817144177@nixpkgs.nixlore.dev>
In-Reply-To: <111951@nixpkgs.nixlore.dev>
References: <111951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111951#issuecomment-817144177
X-GitHub-Login: f4814
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is now possible to set `services.quake3-server.baseq3` to a path anywhere on your filesystem. (It can also still be a package, and that still is the default). If `services.quake3-server.baseq3` is not on the nix store the *.pk3 files will be searched in `${services.quake3-server.baseq3}/.q3a/baseq3`, because ioquake is hard to work with. To ensure reproducibility I used systemd's ReadOnlyPaths feature.

I hope this makes everybody happy.
