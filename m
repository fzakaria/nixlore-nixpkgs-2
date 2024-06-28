From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix cross compilation for armv7l
Date: Fri, 28 Jun 2024 09:36:46 +0000
Message-ID: <220204.c2196511542@nixpkgs.nixlore.dev>
In-Reply-To: <220204@nixpkgs.nixlore.dev>
References: <220204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220204#issuecomment-2196511542
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don’t see how that would be slow given that only a handful of build steps actually need an emulator.

You misunderstood me. I was attempting to do that, and I was failing because the build system was mixing the host and build architectures.. at least, that is what I thought was happening. In the end, it turned out that I had an issue with the modification script, and it all went crashing down way later with some dependencies and errors about invalid architecture. My message was about, at that moment, seeing the only option to build it all in the host platform and thus emulate everything (that would be slow). In the end, I was able to solve it. I will push here the reworked version that uses an emulator to compile it. It started working once I fixed some stupid errors (missing commas).

Edit: with this change it should probably target staging, what do you say?
