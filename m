From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] modules-closure.sh: rewrite to use modinfo + small rust program
Date: Tue, 26 Jan 2021 22:21:50 +0000
Message-ID: <109094.c767865872@nixpkgs.nixlore.dev>
In-Reply-To: <109094@nixpkgs.nixlore.dev>
References: <109094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109094#issuecomment-767865872
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think our rust infrastructure should be cross-compile ready. I don't know about writers but a fix should not be that complicated. Otherwise just switching to `buildRustPackage` would be the easy fix.

Hm, I guess I had a wrong commit up when I last tried, yesterday, as it failed to build relatively early. Trying fresh, and the `writeRust` writer currently doesn't work, but `manix` cross-compiled fine. So there's some work to do yet, but nothing too concerning as our Rust ecosystem itself proves to be able to manage.

We don't yet have a job in Hydra to look at to guesstimate whether Rust cross-compilation through `pkgsCross` is consistently working well or not.

Note that the concern is still present: we shouldn't add dependencies (any!) to the base system unless cross-compilation for them is figured out.

Sorry to for the noise right here.
