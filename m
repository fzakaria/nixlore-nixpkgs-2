From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Thu, 28 Sep 2023 08:52:16 +0000
Message-ID: <254813.c1738738224@nixpkgs.nixlore.dev>
In-Reply-To: <254813@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#issuecomment-1738738224
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lorenzleutgeb What was the cause of the FOD error?

Cause of FOD error: I bumped the version of Rosenpass to use from 0.2.0 to 0.2.0-12-gb7a7684, then tested, got a failure (see below), then tried 0.2.0 again, and then deciding to stick with 0.2.0-12-gb7a7684 and fixing the failure the next day. In that last version change I forgot to also change the cargo hash, which resulted in the FOD hash mismatch. So it's really my fault fiddling with the versions back and forth and being tired. Nothing of importance regarding the PR.

> And how did the tests fail?

I removed the `extra_params` option, which had a default of `[]` from the module, and did not think of the implications. With the option removed, peer configuration did not contain a `extra_params = []` line, but no line specifying `extra_params`. Since [`extra_params` is not an `Option` in `rosenpass::config::WireGuard`](https://github.com/rosenpass/rosenpass/blob/b7a76849b7dee49cadf8aa182e88b4a94fe5f788/src/config.rs#L36-L59), you'll get `RosenpassPeer.wg == None`, thus Rosenpass will not exchange any keys, failing the test. I have since filed https://github.com/rosenpass/rosenpass/pull/135 and added that patch to this PR.
