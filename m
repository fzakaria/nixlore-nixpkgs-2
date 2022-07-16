From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/setup.sh: fix parallel make
Date: Sat, 16 Jul 2022 05:57:48 +0000
Message-ID: <174473.c1186096968@nixpkgs.nixlore.dev>
In-Reply-To: <174473@nixpkgs.nixlore.dev>
References: <174473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174473#issuecomment-1186096968
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't just about hydra.  And I don't think it's good to go without any `-l` limit.  By default that would parallelize up to _square_ of your number of cores, and that would be quite likely to exhaust RAM.

So indeed the point is to protect the machine from overloading, even though it's quite a crude method.  My experience of using the current setting on a 32-core is OK, but I can imagine it could be considered limiting if you have lots of non-CPU load (e.g. from rotating drives).

For an easy step, I think it would be nice to allow to override make's `-l` by a setting separate from its `-j` which each machine could configure.  (EDIT: sounds like https://github.com/NixOS/nixpkgs/issues/124166)  For a better scheduling, different nix builds would have to "communicate together" by something better than this current-load metric.  An attempt was in PR https://github.com/NixOS/nixpkgs/pull/143820
