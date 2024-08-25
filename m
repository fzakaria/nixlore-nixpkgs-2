From: "filmil" <filmil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: building package with bazel and clang fails due to C++ headers not found
Date: Sun, 25 Aug 2024 11:17:36 +0000
Message-ID: <150655.c2308786958@nixpkgs.nixlore.dev>
In-Reply-To: <150655@nixpkgs.nixlore.dev>
References: <150655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150655#issuecomment-2308786958
X-GitHub-Login: filmil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yone running into this: Until this is available in the NixOS clang configuration, I've worked around this in my project by adding the`-xc++` flag in the `.bazelrc` as option to be passed to the compiler.

Unfortunately, this only works if you are using the compiler directly. If you are passing the compiler binary name, apparently it does not work.

To explain a bit, [kythe][kk] is a code indexer that uses the `cc` binary to replay compilation.  When it uses the `cc` wrapper from `nix`, it will not use `--cxx...` by default, leading to failures.

Would be nice to remove this lever permanently and allow C++ compilations to pass even if invoked as `cc` instead of `cc++`.

[kk]: https://github.com/google/kythe

IIRC someone had a patch that simply adds the C++ include paths to the default system paths of `cc`.  Are there any special downsides to this (easy) fix?
