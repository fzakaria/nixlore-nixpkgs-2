From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Start to break up static overlay
Date: Sun, 20 Dec 2020 20:19:09 +0000
Message-ID: <107238.c748665745@nixpkgs.nixlore.dev>
In-Reply-To: <107238@nixpkgs.nixlore.dev>
References: <107238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107238#issuecomment-748665745
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 

> I do not need them to build static executables (e.g. I don't need a statically linked curl exe; that just makes it more complicated)

remember the `hostPlatform` part. For `pkgsCross`, `stdenv.buildPlatform.isStatic = false` while `stdenv.hostPlatform.isStatic = true`. A build-time `curl` won't be statically linked.

But stepping back a bit, `stdenv.buildPlatform.isStatic` already exists, and the overlay has all the same issues you describe as this PR. I would think actually think this is is closer to what you want, because it's much easier to make more parameters than make more overlays.
