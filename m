From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plausible, nixos/plausible: Default to listen on localhost.
Date: Thu, 13 Jan 2022 03:19:36 +0000
Message-ID: <130297.c1011743934@nixpkgs.nixlore.dev>
In-Reply-To: <130297@nixpkgs.nixlore.dev>
References: <130297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130297#issuecomment-1011743934
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada Regarding

In https://github.com/NixOS/nixpkgs/commit/9c71958cfa5ae6ef0d1a1159ae4a10ae9f23dba9#diff-77a3dd66631fe818ad92b50d7abcaa3812f98c6f0b738cdcd64b1c3520b32becR174 and https://github.com/NixOS/nixpkgs/pull/143345#issuecomment-953774460 you enabled

```nix
services.epmd.enable = true;
```

for Plausible. But don't you still have to do

> I think we should add `-start_epmd false` at the end so that the release doesn't start epmd by itself

so that there aren't 2 `epmd`s running (and the one Plausible starts might still go zombie) as you commented in the other thread?
