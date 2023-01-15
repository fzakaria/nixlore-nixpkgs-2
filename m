From: "gkleen" <gkleen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/chrony: disable PrivateDevices setting
Date: Sun, 15 Jan 2023 20:03:18 +0000
Message-ID: <210959.c1383238527@nixpkgs.nixlore.dev>
In-Reply-To: <210959@nixpkgs.nixlore.dev>
References: <210959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210959#issuecomment-1383238527
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thoughts about including [the nixos test I wrote](https://github.com/NixOS/nixpkgs/commit/a072d055e58587b6aba777545e62799071ba5287) to catch any future regressions in this area?
> 
> I forgot to mention this elsewhere but, note that many NixOS tests are run inside virtual machines, and there are caveats related to ptp virtio drivers; at least as of a few years ago they only worked on x86_64, and were not supported on our AWS instances for CI (since I believe it requires host kernel _and_ guest kernel support.) Therefore this test may not actually work reliably in many CI environments.
> 
> See this comment from PR #51338 for some details: [c3ae1d3#diff-d5c7ac30b7b280243cb782a539ed7d45de19c246212d9a1b16854d824bd08db6R19-R29](https://github.com/NixOS/nixpkgs/commit/c3ae1d3b8f111888185cf966abb21d8682c03083#diff-d5c7ac30b7b280243cb782a539ed7d45de19c246212d9a1b16854d824bd08db6R19-R29)
> 
> It is possible the situation has improved since then (3.5 years.) We can still include the test and can run it manually on Chrony changes, however, if it hasn't.

Let's just have a look (if that even works for me):

@ofborg test chrony-ptp
