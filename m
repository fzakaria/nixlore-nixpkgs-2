From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails with getting attributes of path /nix/store/...: No such file or directory
Date: Tue, 27 Jul 2021 08:19:41 +0000
Message-ID: <126141.c887312200@nixpkgs.nixlore.dev>
In-Reply-To: <126141@nixpkgs.nixlore.dev>
References: <126141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126141#issuecomment-887312200
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> heavy_check_mark @regnat verified only against 21.05, but it does fix the issue; Nix finishes the system build.

Yay! I’ve opened https://github.com/NixOS/nix/pull/5053 so that we can have a proper release with the fix

> Though what I don't understand is why I can't reproduce this issue on the master branch of Nix... 

https://github.com/NixOS/nix/commit/3dbd83b9a196b8c58eda9b6033442bf2020a9f60 (the faulty commit) is a backport of https://github.com/NixOS/nix/commit/5985b8b5275605ddd5e92e2f0a7a9f494ac6e35d (which is on master), but I had to rework it a little bit as the code had changed in the meantime. And that’s when I introduced the bug.
