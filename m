From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Tue, 19 Jan 2021 15:16:11 +0000
Message-ID: <100655.c762908342@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-762908342
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it also differs between builds of NixOS: builds of NixOS with different versions of glibc are not intended to be ABI-compatible with each other,

That's correct, they're compatible if your base installation has an older version of glibc, and you bring in packages with a new version. So people using the 20.09 release (glibc==2.31) can bring in binaries from unstable (glibc==2.32). But glibc will die with a `missing symbols ...` error if you start loading from a package linked against a newer version and eventually find a library linked against an newer version (trying to load gui applications from an old release). Usually this is only an issue if the application usings the video driver hack we have.

I mention [here](https://github.com/NixOS/nixpkgs/issues/108598#issuecomment-755660530) that we may want to build the drivers against an older version of glibc, so there's a better range of compatibility than just "the latest"
