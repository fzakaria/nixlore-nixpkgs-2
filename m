From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mark flaky NixOS tests
Date: Tue, 28 Feb 2023 12:06:21 +0000
Message-ID: <216828.c1448069764@nixpkgs.nixlore.dev>
In-Reply-To: <216828@nixpkgs.nixlore.dev>
References: <216828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216828#issuecomment-1448069764
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what good is it to make Hydra run them all the time when we don't do anything with the result?

We could do something with the result. After a sufficient number of successes we may consider a test stable again. This can happen when a non-deterministic bug is fixed in the actual program, and the test code was ok all along.

We could run only those tests that have been worked on since they were marked as flaky, by introducing another type of marking.
As a compute cost optimization we could then choose not to run those tests. That removes the last edge of the state machine:

```
regular -> flaky        -- discovered to be flaky
regular -> stage        -- discovered flaky with obvious fix (but not quite certain)
stage -> flaky          -- test is still flaky and not worked on anymore
stage -> regular        -- test has run successfully for many times
flaky -> stage          -- test has been improved
flaky -> regular        -- non-deterministic bug has been fixed without changing the test
```

I think compute should be cheap enough to let us make use of the `flaky -> regular` edge, possibly even for tests that are timeouts.

I don't really like the name I came up with. _Stage_ could be _trial_ or _recovery_ or something.
