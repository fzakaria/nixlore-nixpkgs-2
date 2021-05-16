From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcbuild: 0.1.2-pre -> archived, fix build (x86_64-linux)
Date: Sun, 16 May 2021 11:42:04 +0000
Message-ID: <123106.c841805653@nixpkgs.nixlore.dev>
In-Reply-To: <123106@nixpkgs.nixlore.dev>
References: <123106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123106#issuecomment-841805653
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually there is probably still one mentioned in the OP https://hydra.nixos.org/build/142008015, but that is on x86_64-linux (likely because of the gcc10). If the version bump fixes it, we should do it. Otherwise, it's fine to mark xcbuild as broken on Linux.

Yes, the build I wanted to fix is the x86_64-linux build. The version bump _alone_ does not fix the build, the small patch is also required. If we mark it as broken on linux and don't want to include a patch, we could instead also remove the x86_64-linux version, because the upstream repo is archived, so the build is not expected to be fixed upstream. Otherwise we fix the build for linux with the small patch, and keep the linux version around as well, then we just have to deal with the world-rebuild on darwin.

What's the preferred solution?
