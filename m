From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.labgrid: init at 0.3.1
Date: Wed, 17 Feb 2021 16:01:36 +0000
Message-ID: <110717.c780660241@nixpkgs.nixlore.dev>
In-Reply-To: <110717@nixpkgs.nixlore.dev>
References: <110717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110717#issuecomment-780660241
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This looks a bit odd, but it does not seem to cause issues. Do you know whats happening here? @Emantor
> 
> ```
> =============== 201 passed, 31 skipped, 27 deselected in 36.30s ================
> An exception occured during cleanup, call the cleanup() method on targets yourself to handle exceptions explictly.
> Error: {} [Errno 2] No such file or directory: 'ssh'
> An exception occured during cleanup, call the cleanup() method on targets yourself to handle exceptions explictly.
> Error: {} [Errno 2] No such file or directory: 'ssh'
> An exception occured during cleanup, call the cleanup() method on targets yourself to handle exceptions explictly.
> Error: {} child has vanished
> Finished executing pytestCheckPhase
> ```
> 
> Apart from that I'm also content with the state of this.

Yes, we do have some tests which setup a mocked SSH connection, but during teardown we try to cleanup all connections. The cleanup tries to use `ssh`, but this is not available during the test run on NixOS. The cleanup code was added after the tests were introduced and almost every other platform does have `ssh` available while running the tests. IMO this is fine to ignore for now, I'll fix the tests for the next release so this should vanish on the next update.
