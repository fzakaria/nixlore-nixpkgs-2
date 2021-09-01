From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AdoptOpenJDK should build from source
Date: Wed, 01 Sep 2021 21:53:17 +0000
Message-ID: <136308.c910806599@nixpkgs.nixlore.dev>
In-Reply-To: <136308@nixpkgs.nixlore.dev>
References: <136308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136308#issuecomment-910806599
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are quite a few packages in nixpkgs that are not built from source, either because the software is proprietary or just very difficult to build. Other compilers/language runtimes, including [Rust](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/rust/bootstrap.nix) and [Go](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/go/bootstrap.nix), use similar 3rd-party pre-built binaries for bootstrapping. This situation is not ideal, and people are [working on improving it for Rust](https://github.com/NixOS/nixpkgs/pull/85542), but I don't think it makes sense to single out OpenJDK and particularly not AdoptOpenJDK.

AdoptOpenJDK *is* prebuilt binaries and nothing else. I don't think they even apply any patches, so if you were to build from source it wouldn't really be AdoptOpenJDK anymore and would be equivalent to our normal `openjdk` package. If we could remove AdoptOpenJDK from our bootstrapping process, then it might make sense to just get rid of the package altogether.
