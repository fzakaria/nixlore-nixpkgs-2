From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker-compose leaks python in PATH
Date: Tue, 03 Nov 2020 12:21:03 +0000
Message-ID: <102468.c721083607@nixpkgs.nixlore.dev>
In-Reply-To: <102468@nixpkgs.nixlore.dev>
References: <102468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102468#issuecomment-721083607
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python is always propagated by products of `buildPython*`. While undesirable in situations like these, it is not really possible to get rid of.

Note `mkShell` is a hack, that in the end is just `stdenv.mkDerivation` and is thus for build-time, not run-time. The reason it works is because it runs hooks, which is also the reason you encounter this issue.

In a way, it would be nice if you could say "now I need a run-time shell, don't use propagation". That would work, however, it likely means your `$PATH` is not constructed either. What we need is to become better at distinguishing between run-time and build-time hooks, and have Nix support that (with the new `nix shell` and `nix develop`).
