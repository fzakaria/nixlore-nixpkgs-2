From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jenkinsapi: fix build
Date: Sun, 06 Sep 2020 22:04:33 +0000
Message-ID: <91673.c687914130@nixpkgs.nixlore.dev>
In-Reply-To: <91673@nixpkgs.nixlore.dev>
References: <91673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91673#issuecomment-687914130
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WFM, non-nixos linux x86_64.

On macos (tested 10.14), it seems `requests-kerberos` is broken, so its inclusion as a build dependency prevents this from being "fixed" on darwin.

You could either disable the tests for darwin (`doCheck = !stdenv.isDarwin`, include a comment why) or narrow down and disable the tests that require `requests-kerberos` _if_ there's a clear distinction, and selectively enable them on non-darwin.

Either way, rebase this to an updated `master` and we'll look at getting it merged.
