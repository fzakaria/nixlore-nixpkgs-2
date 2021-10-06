From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coreboot-toolchain: Introduce update script
Date: Wed, 06 Oct 2021 21:59:43 +0000
Message-ID: <140383.r773259828@nixpkgs.nixlore.dev>
In-Reply-To: <140383@nixpkgs.nixlore.dev>
References: <140383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140383#pullrequestreview-773259828
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

In general I like this change. Looks much cleaner than the code was before. I have one remark regarding `callPackage`.

When I run the script I get this failure:
```
[0.0 MiB DL]
error: unable to download 'https://downloads.sourceforge.net/sourceforge/expat/expat-2.2.9.tar.bz2': HTTP error 404
```
but on the other hand I get a lot more dependencies pulled in than are in your `sources.nix` what’s up with that?

When I run this script it outputs the `sources.nix` to the nixpkgs root, shouldn‘t it update the current file in place?

Also can you set the `passthru.updateScript` attribute?
