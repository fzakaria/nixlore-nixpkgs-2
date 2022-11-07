From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: disabled tests on powerpc64le-linux
Date: Mon, 07 Nov 2022 06:00:28 +0000
Message-ID: <198591.r1169827770@nixpkgs.nixlore.dev>
In-Reply-To: <198591@nixpkgs.nixlore.dev>
References: <198591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198591#pullrequestreview-1169827770
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please don't merge this.

The problem on Darwin is caused by the Rosetta emulator; it has nothing to do with the powerpc64le situation:

https://github.com/NixOS/nixpkgs/pull/191339#issuecomment-1250205225

The test failure isn't a false positive.

Disabling the tests here is risky.  Remember that Nix itself uses boehm-gc.

I'm filing another PR that disables the optimization which is causing the tests to fail.  Github won't let me ```suggest it here because it touches parts of the file which are more than three lines away from your changes.
