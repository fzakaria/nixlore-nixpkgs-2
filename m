From: "pbar1" <pbar1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sapling: init at 0.1.20221118-210929-cfbb68aa
Date: Thu, 24 Nov 2022 00:28:41 +0000
Message-ID: <201798.c1325800475@nixpkgs.nixlore.dev>
In-Reply-To: <201798@nixpkgs.nixlore.dev>
References: <201798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201798#issuecomment-1325800475
X-GitHub-Login: pbar1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've looked at Darwin.
> 
> Darwin build log
> Indeed, it is probably that comment you found in Cryptography. Notably, it is not being given the link flag to link to cpython, which is obviously why it's unresolved, due to being built in "extension module" mode (https://github.com/dgrunwald/rust-cpython/blob/master/python3-sys/build.rs#L347). But if it's expected to be built with those symbols _expected_ to be unresolved, that now makes sense to me.
> 
> I would support merging this as-is and fix up macOS setup later unless it's obviously easy.

It would seem that's expected (unresolved) on macOS targets - believe I saw them in the setuptools_rust or PyO3 docs mentioned, but it was somewhat buried. The Sapling source does pass the right config in its file `eden/scm/distutils_rust/__init.py__`, but I haven't been able to replicate it via passing RUSTFLAGS to the build yet. Thanks for looking into it @lf-! I agree that releasing then filing a bug to fix the macOS build is the way to go.
