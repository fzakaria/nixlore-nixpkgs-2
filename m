From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toppler: fix darwin build
Date: Wed, 26 May 2021 11:17:45 +0000
Message-ID: <124453.r668892261@nixpkgs.nixlore.dev>
In-Reply-To: <124453@nixpkgs.nixlore.dev>
References: <124453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124453#pullrequestreview-668892261
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This hang happens because Hydra runs the job while logged out. The conftest for SDL 1 runs a small program that includes SDL.h, thus uses SDL_main, thus tries to boot AppKit. The actual application main is supposed to run from applicationDidFinishLaunching, but that never happens.

Please add a comment about it in the code or at least in the commit message

> Unfortunately, it doesn't seem to really work yet. When launching it, it sometimes segfaults, other times shows just a blank window. (Seeing this with more SDL 1 apps, perhaps it's just broken on Big Sur?) But this should at least save us a CI hang every time it tries to rebuild.

Hmm, I wonder if we should just mark it as broken then
