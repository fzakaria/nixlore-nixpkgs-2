From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.poetry-core: 1.5.1 -> 1.6.1
Date: Wed, 16 Aug 2023 21:34:58 +0000
Message-ID: <244535.c1681300455@nixpkgs.nixlore.dev>
In-Reply-To: <244535@nixpkgs.nixlore.dev>
References: <244535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244535#issuecomment-1681300455
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does everyone feel about merging this?

Starting in `packaging` version 22 (https://github.com/pypa/packaging/pull/513), the platform tag used in the wheel name on x86_64-darwin is now the real OS version number (e.g. 11.0, 12.0, 13.0) instead of 10.16, which is an old version number that is still around for compatibility reasons after Apple changed their versioning scheme in Big Sur from 10.X to 1X.Y. This is not ideal both before and after the change because it's not hermetic: the tag in the wheel name depends on the OS of the building machine, but it's been OK because we build the wheel and immediately install it in the same derivation on the same machine, so both steps should see the same tag.

Except, it's broken now because `pip` has _not_ updated its vendored version of `packaging` while `poetry-core` has, and the tags disagree between the two tools even on the same machine.

So I see the following options:

1. Commit this change, which downgrades `packaging` inside of `poetry-core`.
2. Patch the vendored `packaging` inside of `pip` with https://github.com/pypa/packaging/pull/513/commits/1ec97e2bc3c8ed3f158a96ee33a6b64fe6c1f115.
3. Run `pip` with `SYSTEM_VERSION_COMPAT=0` in `pipInstallHook` to mimic the new `packaging` behavior.
4. Do not use `pip` to install (switching to `installer` is in progress but still needs time to fix other issues).

I don't have a strong opinion which option we decide, but I'm hoping we can come up with a path forward.
