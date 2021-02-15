From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs is a mess
Date: Mon, 15 Feb 2021 20:39:53 +0000
Message-ID: <107539.c779438247@nixpkgs.nixlore.dev>
In-Reply-To: <107539@nixpkgs.nixlore.dev>
References: <107539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107539#issuecomment-779438247
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> Separated of corresponding language implementations, to maximise the fun of coordinating CI.
>Can you elaborate? We're talking about package repositories; presumably the inputs to these flakes would be the same language implementations we have currently in nixpkgs. The main coordination point would be test suites to ensure updates don't occur when a representative sample of packages fail to build.

So now to update Python you need to make the PythonPackages flake unbuildable without locking, then separately fix it?

>> Except for every language ecosystem I have heard about that applies various fix-ups manually on every large update
>Can you provide examples?

Haskell ecosystem has a ton of overrides. Common Lisp ecosystem has a ton of overrides (relative to the number of included packages). Python ecosystem seems to be mainly carefully picking versions to be able to have a single preferred version in most cases (which is not always the latest at PyPI, obviously).

Then there are things (from many ecosystems) that are dependencies of Sage, and not used much for anything else. For these, the updates often wait for upstream Sage support.
