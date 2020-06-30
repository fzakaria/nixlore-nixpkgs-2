From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver.py: delete VM state directory after test run
Date: Tue, 30 Jun 2020 09:43:44 +0000
Message-ID: <91046.c651685440@nixpkgs.nixlore.dev>
In-Reply-To: <91046@nixpkgs.nixlore.dev>
References: <91046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91046#issuecomment-651685440
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Deleting virtual machine images without confirmation seems like the worst possible default imaginable.

Citation needed.

>  It's basically an unprompted rm -rf /

If you mean `rm -rf /` on the host, it is not. If you mean `rm -rf /` on the VM machine, that's precisely what this PR is about: removing a temporary (saved in $TMPDIR) stray state that prevent to interactively run a NixOS test with a deterministic starting point. As Flokli mentioned above, those are test VMs, their state shouldn't have to outlive the test runner; except in some cases for debugging purposes, that's why we added the `--keep-vm-state` escape hatch.

This stray state issue bit me personally twice. Several people publicly stated being bitten by this in these two PRs. Some people also mentioned me being bitten by this at some point in some private side-channels. 

I know as a matter of fact some people are wrapping the test runner in a bash script removing any stray state before running the actual VM test, some other people are moving `TMPDIR` somewhere else to prevent a previous stray state to pollute the VM test. All these things are dirty hack to go around this massive foot gun. As I said earlier, I think the proper fix is to remove this footgun altogether here.

> Shouldn't it be the other way around (--no-keep-vm-state)?

The whole point of this PR is to make the precise opposite behavior the default one.

I'm open to discuss this and change my mind. As a matter of fact, I actually incorporated almost all the requested changes as part of this PR. 

That being said, you need to back up your affirmations with some practical arguments if you want to move this discussion ahead.
