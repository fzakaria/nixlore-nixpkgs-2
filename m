From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/no-x-libs: fix infinite recursion with ffmpeg
Date: Wed, 15 Feb 2023 12:17:55 +0000
Message-ID: <216385.c1431280985@nixpkgs.nixlore.dev>
In-Reply-To: <216385@nixpkgs.nixlore.dev>
References: <216385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216385#issuecomment-1431280985
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not too familiar with no-x-libs but why does that result in an infinite recursion? `ffmpeg_4-minimal` is defined as `ffmpeg_4.override { ffmpegVariant = "headless"; }`.
> 
> If that fixes it, go for it but I really don't understand why it's necessary.

The overlay overrides ffmpeg_4 so ffmpeg_4-minimal is overriding the override here

This is why overrides in all-packages.nix should be avoided
