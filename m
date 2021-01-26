From: "jbalme" <jbalme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Tue, 26 Jan 2021 17:21:57 +0000
Message-ID: <100655.c767697191@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-767697191
X-GitHub-Login: jbalme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[102178](https://github.com/NixOS/nixpkgs/pull/102178) deals with the ld.so.cache issue by making a bwrap in which `/nix/<NAR hash>glibc/etc/ld.so.cache` is a symlink to `/etc/ld.so.cache`. So inside that bwrap, Nix's glibc behaves as if it is reading from `/etc/ld.so.cache`. As long as pressure-vessel bind-mounts `/nix` it should inherit that behaviour from the outer bwrap.

The tricky part is making sure the outer bwrap has the graphics drivers in the right place and `/etc/ld.so.cache` is correctly populated so that pressure-vessel can find them.

What I'm currently working on is just having bwrap bind mount all the graphics drivers from `/run/opengl-driver/*` (which is where they are on the host) to `/usr/*` in the bwrap and generating the cache at run time.
