From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add toApp
Date: Tue, 01 Sep 2020 11:58:58 +0000
Message-ID: <95615.c684799740@nixpkgs.nixlore.dev>
In-Reply-To: <95615@nixpkgs.nixlore.dev>
References: <95615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95615#issuecomment-684799740
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be about making script writing easier, but the flakes app feature doesn't seem to be intended for this. Instead it's intended for desktop apps (or similar?) and potentially sandboxing those.

To keep the terminology consistent, we need a different name for this function (or derivation attribute for that matter). I suggest `command` or `program`.

For both `app`s and derivations it makes sense to have a `program` attribute. So perhaps this should be `toProgram` and stdenv could provide a checked attribute named `program`.

`command` isn't a thing yet afaik, but I think it makes sense to have `defaultCommand` next to `defaultApp`, considering that some desktop apps come with a cli and both flake attributes have different needs wrt sandboxing.

A `toApp` function may make sense, to turn a derivation with a `program` into a flake app _input_ instead: `p: { type = "app"; program = inherit (p) program; }`
