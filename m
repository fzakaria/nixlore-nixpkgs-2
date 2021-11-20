From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch` crashes/quits DE/WM
Date: Sat, 20 Nov 2021 16:46:58 +0000
Message-ID: <146727.c974677454@nixpkgs.nixlore.dev>
In-Reply-To: <146727@nixpkgs.nixlore.dev>
References: <146727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146727#issuecomment-974677454
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While trying to upgrade the system using nixos-rebuild switch, it crashed/quit the window manager (I'm using Sway) and hang there with a black screen and a white cursor forever. I had to force the machine to shutdown.

I can confirm that part. Sway didn't technically crash (at least in my case) but I kinda got thrown back to the tty/VT and had to kill Sway via Ctrl+C. Really sucks... Likely another case of a komplex NixOS / activation script change that got merged without a proper review. It first happened to me during this week (I didn't update for a while) and I'll try to trace it down during the weekend (was already on my TODO list).

Might be something like https://github.com/NixOS/nixpkgs/pull/141192 (could be completely unrelated but I immediately disliked what I saw there tbh).
