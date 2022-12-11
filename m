From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_18-bin: add darwin support
Date: Sun, 11 Dec 2022 03:49:15 +0000
Message-ID: <205584.c1345449108@nixpkgs.nixlore.dev>
In-Reply-To: <205584@nixpkgs.nixlore.dev>
References: <205584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205584#issuecomment-1345449108
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat 10 Dec 2022, Nick Cao wrote:
> 
> @NickCao approved this pull request.
> 
> As the darwin builds involves (nearly) no patching and mangling, I think we can trust upstream to provide at least working binaries. Cutting the trouble of running the lengthy and likely failing tests. But if they somehow magically pass without us doing anything, I'd like to flip that switch on.

Those tests are the only thing that stands between us and shipping software to our users that potentially give faulty outputs though. This was the case for our source builds until you beat them into shape @NickCao and it has been the case for the *official* aarch64-darwin binaries in the past. So I do not think that this is a theoretical concern. In addition, it is not like the *binary* Julia packages sit on top of a deep dependency stack that causes them to be rebuilt and tested frequently, so I am not sure the computation argument holds much weight in this case.

Thus I will reserve my judgement until @wegank shares the status of the tests for x86_64-darwin and aarch64-darwin. Our primary responsibility is to our users and I think they should be able to trust that something in Nixpkgs delivers the expected, correct output if it is not marked as broken.
