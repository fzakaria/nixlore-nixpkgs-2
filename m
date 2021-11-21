From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 21.11
Date: Sun, 21 Nov 2021 19:49:15 +0000
Message-ID: <144627.c974883225@nixpkgs.nixlore.dev>
In-Reply-To: <144627@nixpkgs.nixlore.dev>
References: <144627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144627#issuecomment-974883225
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @smancill if possible could you submit some of the fixes to the packages upstream repo?

I sent one, I may send a couple more.

Here is the list of packages in my PR that required to be patched in order to work on darwin, if somebody else wants to help:

- [python3Packages.ledgerwallet](https://github.com/NixOS/nixpkgs/pull/146447): **Edit:** now with upstream patch (#147065).
- [python3Packages.pdftotext](https://github.com/NixOS/nixpkgs/pull/146519): **Edit:** upstream released new version with fix (#147181).
- [convbin](https://github.com/NixOS/nixpkgs/pull/146529): This is a nixpkgs-only patch, nothing to send to upstream.
- [lrzip](https://github.com/NixOS/nixpkgs/pull/146662): Homebrew is also patching it. There is an open issue about it but not much done. It needs a proper patch to `configure.ac`.
- [masscan](https://github.com/NixOS/nixpkgs/pull/146664): This is a nixpkgs-only patch, nothing to send to upstream.
- [python3Packages.m3u8](https://github.com/NixOS/nixpkgs/pull/146667): **Edit:** now with upstream patch (#147163).
- [apache-airflow](https://github.com/NixOS/nixpkgs/pull/146715): Temp dir already patched upstream, but when I tried to bump the version I found that the tarball now has no tests, so I just kept the version and patched it manually.
- [fluent-bit](https://github.com/NixOS/nixpkgs/pull/146832): **Edit:** now with upstream patch (#147064).
- [python3Packages.pyahocorasick](https://github.com/NixOS/nixpkgs/pull/146838): **Edit:** now with upstream patch (#147066).
- [arj](https://github.com/NixOS/nixpkgs/pull/146891): Package is [16 years old](http://arj.sourceforge.net). Nothing to do.
- [libqb](https://github.com/NixOS/nixpkgs/pull/146896): Not sure about it, I just made it work on darwin.
- [hdr-plus](https://github.com/NixOS/nixpkgs/pull/146898): **Edit:** now with upstream patch (#150147)..
- [ctl](https://github.com/NixOS/nixpkgs/pull/146900): No development in more than 7 years. Nothing to do.
