From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Wed, 13 Jan 2021 00:24:46 +0000
Message-ID: <108063.c759121669@nixpkgs.nixlore.dev>
In-Reply-To: <108063@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#issuecomment-759121669
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My comment "If we're fine depending on a compiler" was a bit ironic - we won't get around to not having gcc in the build closure, as well as some pretty commonly used programming languages and build tools.

Using something like ruby, nodejs or haskell is obviously too big due to its build closures, but maybe there's a compromise. While I appreciate all the work that went into this, I'm indeed a bit afraid of creating an entire tool *just to render nixpkgs documentation*.

I stumbled over https://github.com/fletcher/MultiMarkdown-6, which seems to be pretty much self-contained (except using `cmake` as a build system, but we need that anyways). It supports Math, TOC, Glossaries, Footnotes and a bunch of output formats, and is probably more sustainable in the longer run than writing our own.
