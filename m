From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Switch to PyPA build, installer, and flit-core to build Python packages
Date: Wed, 02 Aug 2023 01:58:58 +0000
Message-ID: <245509.c1661371623@nixpkgs.nixlore.dev>
In-Reply-To: <245509@nixpkgs.nixlore.dev>
References: <245509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245509#issuecomment-1661371623
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feedback response:

> The builder should not bother anymore with Python 2. For Python 2 there can be a copy of the builder, probably just the legacy one using pip.

I created a copy of mk-python-derivation in a commit for Python 2. The only changes from the original one are:

1. It removes support for format == "flit", since that doesn't work on Python 3.
2. It removes usage of `pythonNamespacesHook`, which was only used for Python >= 3.3.

> Can you add the meta to the bootstrap packages as well?

The bootstrap packages currently inherit meta from the main packages under `python-modules`. I hope that's OK.

> Is it possible to keep bootstrapped-pip and its hook around? I would not be surprised if somebody is using this directly. It would have to be deprecated.

I dropped the commit removing it.

> Have you tested with cross? I wonder whether that functions (with the nested bootstrap attribute set)

I have not, I'll figure out how to test it.

---

With help from @adisbladis, I added a commit that updates poetry2nix's wheel override so that it should work with the new wheel derivation.
