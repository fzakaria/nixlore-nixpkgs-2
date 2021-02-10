From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $SOURCE_DATE_EPOCH is always 1 if `src=` points to a local directory
Date: Wed, 10 Feb 2021 18:52:21 +0000
Message-ID: <112595.c776932534@nixpkgs.nixlore.dev>
In-Reply-To: <112595@nixpkgs.nixlore.dev>
References: <112595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112595#issuecomment-776932534
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To summarize: the question is - _should **unpacked** sources be a Nix derivation_?

The current answer is "sometimes" (depending on whether one uses `fetchurl` or `fetchgit`) and the consequences are:
1. `$SOURCE_DATE_EPOCH` works sometimes. sometimes it is set to "1"
2. sometimes there are source files older than 1980, and there are tons of workarounds (which suddenly become needed just after changing from `src=fetchurl{...}` to `src=fetchgit{...}` or `src=./dev/dir`)
