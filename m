From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver.py: delete VM state directory after test run
Date: Mon, 29 Jun 2020 17:46:46 +0000
Message-ID: <91046.c651266764@nixpkgs.nixlore.dev>
In-Reply-To: <91046@nixpkgs.nixlore.dev>
References: <91046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91046#issuecomment-651266764
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Deleting virtual machine images without confirmation seems like the worst possible default imaginable.

From the discussions in https://github.com/NixOS/nixpkgs/pull/90663#issuecomment-645572673, cleaning up, plus a `--keep-vm-state` flag to override the behaviour was what most people felt reasonable. Cleanup is explicitly done on startup (not teardown), so post-mortem analysis is possible, no matter how the flag is set.

This is called `test-driver`, I wouldn't consider its artifacts to be worth keeping, at least not by default. If this wants to rely on state from previous invocations, these runs should be part of the `testScript` itself IMHO.

As described in the linked issue, multiple people ran into annoying behaviour, until they realized it was the qcow file that was kept between restarts. If people want that behaviour, they have a way to opt in to it - and it's documented in the release notes, too.
