From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tvbrowser: fix, update, build from source, add small test
Date: Sat, 04 Feb 2023 16:49:45 +0000
Message-ID: <210902.c1416798430@nixpkgs.nixlore.dev>
In-Reply-To: <210902@nixpkgs.nixlore.dev>
References: <210902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210902#issuecomment-1416798430
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# First commit:

> tvbrowser: add myself (Yarny) as maintainer

OK, keep it as is.

# Second commit:

> tvbrowser: track required JDK version
>
> The minimal JDK version required by tvbrowser is encoded in its download
> URL. Track it by using a let binding.

# Third commit:

> tvbrowser: 4.0.1 -> 4.2.7
>
> Fixes tvbrowser, broken since NixOS@48978fb
>
> Update the makeWrapper flags according to the `tvbrowser.sh` script provided
> by upstream.
>
> Release notes: https://www.tvbrowser.org/index.php?id=news
>

# Fourth commit:

> tvbrowser: add {pre,post}Install decoration hooks

This is universal unwritten knowledge now.

# Fifth commit:

> tvbrowser: build from source This commit changes from a precompiled bundle to
> a source file. Accordingly, the expression file is renamed to `default.nix`
> and the old attribute name is changed to `tvbrowser`, the old one being now a
> throw-message.

> The upstream build script tries to download the news plugin; so, we provide
> this and pass it as a parameter.

> Given that this is still a piece of a precompiled Java bytecode, along with a
> main readable source bundle, `meta.sourceProvenance` is updated accordingly.

# Sixth commit:

keep it.

# Seventh commit:

> tvbrowser: move installation directory to /share/tvbrowser
>
> In accordance to the conventions stated in the Nixpkgs manual:
>
> https://nixos.org/manual/nixpkgs/stable/#sec-language-java .

# Eighth commit:

> tvbrowser: use upstream desktop file

No need for that confusing and redundant explanation. We don't need to justify
why we are sticking to upstream-provided facilities.

# Ninth commit:

> tvbrowser: use upstream wrapper script

Same motivation as above.

# Tenth commit:

> tvbrowser: update meta.license and add other meta attributes
>
> The file `txt/COPYRIGHT.txt` in the source archive states it as
> GPL3+-licensed.

# Finally

Also, I suggest to create

`meta.changelog = "https://www.tvbrowser.org/index.php?id=news";`

Phew!
