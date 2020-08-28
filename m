From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/test-driver: Use guest time when using sleep
Date: Fri, 28 Aug 2020 22:55:28 +0000
Message-ID: <96571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96571
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the Perl driver, `machine.sleep(N)` was doing a sleep on the guest machine instead of the host machine. The new Python test driver however uses `time.sleep()`, which instead sleeps on the host.

While this shouldn't make a difference most of the time, it *does* however make a huge difference if the test machine is loaded and you're sleeping for a minimum duration of eg. an animation.

I stumbled on this while porting most of all my tests to the new Python test driver and particularly my video game tests failed on a fairly loaded machine, whereas they don't with the Perl test driver.

Switching the `sleep()` method to sleep on the guest instead of the host fixes this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96571
base-commit: a8b95d8b0043683f29d1044d7aeefac9f2651d4d
