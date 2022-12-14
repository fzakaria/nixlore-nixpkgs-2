From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_18-bin: add darwin support
Date: Wed, 14 Dec 2022 12:04:49 +0000
Message-ID: <205584.c1351200421@nixpkgs.nixlore.dev>
In-Reply-To: <205584@nixpkgs.nixlore.dev>
References: <205584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205584#issuecomment-1351200421
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed 14 Dec 2022, Weijia Wang wrote:
> 
> @ninjin I tried setting `JULIA_TEST_NETWORKING_AVAILABLE` to false. However, `getipaddr()` didn't throw an error in the macOS sandbox, so the tests aren't actually filtered.

Good point, re-read the code just now. What a *very* odd way to handle that environment variable on their end. Your current patch disables the tests for *both* Linux and macOS, which is not ideal. If possible it would be better for us not to have to copy paste a chunk of tests from the upstream, but given the code paths in `choosetests.jl` I do not see any better option than your current workaround which is somewhat annoying. Is there some macOS-specific hack we can pull off to make the `getipaddr` call fail by manipulating the environment?

Also, you did not answer this part of my previous e-mail: “[A]re you not adding yourself as a maintainer?”
