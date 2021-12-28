From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: enable failglob
Date: Tue, 28 Dec 2021 06:36:37 +0000
Message-ID: <142860.c1001894023@nixpkgs.nixlore.dev>
In-Reply-To: <142860@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860#issuecomment-1001894023
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 This has nothing to do with `*` vs. `+`. If there’s a file `foo`, the glob `foo*` will match it regardless of whether `failglob` and/or `nullglob` is enabled. (Side note: if you want the behavior of `+`, you can always write `?*`, and there’s also an actual `+(…)` construct that can be used when [`extglob`](https://www.gnu.org/software/bash/manual/html_node/Pattern-Matching.html) is enabled.)

The difference between the default behavior, `failglob`, and `nullglob` has to do with what happens when the glob *fails to match a filename*, not what happens when it *successfully matches an empty part of a filename* ([documentation](https://www.gnu.org/software/bash/manual/html_node/Filename-Expansion.html)).

In most cases, we want to throw an error when a glob fails to match a filename, because that likely indicates a packaging mistake. (Perhaps, for example, we tried to copy `libfoo.so.2*` when the version was incremented upstream to `libfoo.so.3 -> libfoo.so.3.1`.) Hence `failglob` is a good default.
