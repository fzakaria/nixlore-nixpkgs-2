From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psmisc: 23.5 -> 23.6
Date: Tue, 15 Aug 2023 10:12:48 +0000
Message-ID: <248592.c1678710578@nixpkgs.nixlore.dev>
In-Reply-To: <248592@nixpkgs.nixlore.dev>
References: <248592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248592#issuecomment-1678710578
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another possible avenue is change of `killall` behaviour around https://github.com/nhorman/rng-tools/blob/master/tests/rngtestjitter.sh#L6

`psmisc` added a `kill()` fallback in case `pidfd_send_signal()` returns `ENOSYS`:  https://gitlab.com/psmisc/psmisc/-/commit/6892e321e7042e3df60a5501a1c59d076e8a856f

Could it be that you are running some kind of sandbox (like docker) and it filters `pidfd_send_signal()` with some other error errorcode like `EPERM`?
