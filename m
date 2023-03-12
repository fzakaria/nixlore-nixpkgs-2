From: "krav" <krav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obs-studio: ffmpeg with --enable-libsmbclient breaks libusbmuxd
Date: Sun, 12 Mar 2023 15:30:13 +0000
Message-ID: <220837.c1465228456@nixpkgs.nixlore.dev>
In-Reply-To: <220837@nixpkgs.nixlore.dev>
References: <220837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220837#issuecomment-1465228456
X-GitHub-Login: krav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm this works:
`nix shell --impure --expr 'let pkgs=(import <nixpkgs> {}); in ( pkgs.wrapOBS.override { obs-studio = (pkgs.obs-studio.override { ffmpeg_4 = pkgs.ffmpeg_4; }); } { plugins = [ pkgs.obs-studio-plugins.droidcam-obs ]; })'`
