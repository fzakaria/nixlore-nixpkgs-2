From: "rbvermaa" <rbvermaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Too many old Julia versions, 1.5 is not packaged, and all versions fail in tests
Date: Wed, 15 Jul 2020 14:41:03 +0000
Message-ID: <91930.c658809584@nixpkgs.nixlore.dev>
In-Reply-To: <91930@nixpkgs.nixlore.dev>
References: <91930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91930#issuecomment-658809584
X-GitHub-Login: rbvermaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't had a lot of time to work on julia in nixpkgs, so just posting this as a FYI.

We used multiple versions of julia at work, but we use a custom derivation, similar to this: https://gist.github.com/rbvermaa/08f916a63ba4f3f6123f97478309dfa0

We also do not run the tests, but in general it has been working great.

Previously we also used the binary builds patched with patchelf, as there were some differences in the structure of the results of the vanilla binary build provided by julia and what we got when building from source. We gave up on using 'system' libraries, and build the `-full.tar.gz` releases that julia provides, as julia is very specific in the versions for its dependencies (LLVM patches mostly).
