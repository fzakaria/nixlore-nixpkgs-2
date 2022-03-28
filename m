From: "alexandrustana" <alexandrustana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin: codesign_allocate not found
Date: Mon, 28 Mar 2022 15:49:57 +0000
Message-ID: <148189.c1080820563@nixpkgs.nixlore.dev>
In-Reply-To: <148189@nixpkgs.nixlore.dev>
References: <148189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148189#issuecomment-1080820563
X-GitHub-Login: alexandrustana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jmgilman This isn't quite the fix you might expect but at least it will enable you to run the `simple` example.
In [Pill #8](https://nixos.org/guides/nix-pills/generic-builders.html) the author creates another derivation, but this time he points out that there are some differences when you try running the example on darwin.

To build the derivation you need to change the `PATH` variable to look like this:
`export PATH="$coreutils/bin:$clang/bin:$binutils/bin"`
And when building the derivation in the `nix repl` you need to have the following values set:
`clang = clang; coreutils = coreutils;  binutils = clang.bintools.bintools_bin`

I'm sorry in advance if this is not the place for this sort of comment.
