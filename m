From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP]: initrd: Use systemd
Date: Sat, 10 Jul 2021 20:52:44 +0000
Message-ID: <120015.c877702732@nixpkgs.nixlore.dev>
In-Reply-To: <120015@nixpkgs.nixlore.dev>
References: <120015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120015#issuecomment-877702732
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry I commented without reading the rationale (was replying from my email client). So ignore my previous comment.
> 
> If i understand correctly from the PR description the rust program does more than just find the nix closure. I'll have to take a closer look to fully understand what's going on here. A commit message with the rationale would definitely help me understand better.

It does *less* than finding the closure. It only resolves and preserves symlinks and finds shared libraries. It doesn't copy whole paths. This way I don't have to patch all kinds of things like systemd files or the systemd binary itself in ways that patchelf doesn't help with.
