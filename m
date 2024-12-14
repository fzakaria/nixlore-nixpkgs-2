From: "nialov" <nialov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin: NVENC ffmpeg fails when called by jellyfin but works as user
Date: Sat, 14 Dec 2024 12:18:59 +0000
Message-ID: <141298.c2543083202@nixpkgs.nixlore.dev>
In-Reply-To: <141298@nixpkgs.nixlore.dev>
References: <141298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141298#issuecomment-2543083202
X-GitHub-Login: nialov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nvenv` transcoding now works with just:

~~~nix
services.jellyfin = { enable = true; };
~~~

I have no idea why it now works without issue although in the first place I had no idea why the error occurred. I have learned nothing. Either an update has fixed the issue, or, the only thing I can think of that possible affected it, is file/directory permissions of the data directories of `jellyfin` were wrong at first although this is something I already tried to investigate multiple times during the initial debugging.

I did update from `nixpkgs` `4633a7c72337ea8fd23a4f2ba3972865e3ec685d` to `970e93b9f82e2a0f3675757eb0bfc73297cc6370`after having the bug in the first place. However, I see no relevant changes to the configuration.
