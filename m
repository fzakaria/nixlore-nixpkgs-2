From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sat, 18 Mar 2023 08:30:47 +0000
Message-ID: <209870.c1474771963@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1474771963
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, I don't think we should merge the `release-small.nix` changes as they are

Sorry that was a leftover from [my trial-and-error attempts to figure out how Hydra resolves attribute paths](https://github.com/NixOS/nixpkgs/commit/113276b3cd0191106f29ff3bf8a0764f0fa590ee).  We really need tooling that lets people do Hydra's eval step without having to set up Hydra.

You can abort all the jobs from [eval 1792173](https://hydra.nixos.org/eval/1792173).  The next eval should have no warnings (https://github.com/NixOS/nixpkgs/pull/209870/commits/305cee18b4c8c0804252e03289fcdd2226b51dab and https://github.com/NixOS/nixpkgs/pull/209870/commits/2d8a0c918c4511c3773f85c20b2ff8f070c136b7) or spurious jobs (https://github.com/NixOS/nixpkgs/pull/209870/commits/793132f2fe389bc8f16e60a3ac359c6c908e2017) and the fix for `openldap` on aarch64 (https://github.com/NixOS/nixpkgs/pull/209870/commits/4e172f913857c660208a12b545fe5fd281de418e).

If there's anything you can do to make the next eval happen faster that would be nice -- it's been eight hours since the last one.
