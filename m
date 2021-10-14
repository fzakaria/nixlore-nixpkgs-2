From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Check module system example syntax
Date: Thu, 14 Oct 2021 11:43:42 +0000
Message-ID: <141103.c943277640@nixpkgs.nixlore.dev>
In-Reply-To: <141103@nixpkgs.nixlore.dev>
References: <141103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141103#issuecomment-943277640
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a good idea, it could also go hand-in-hand with what I was suggesting [here](https://github.com/NixOS/nixpkgs/pull/136909#issuecomment-932835075):

- for normal values, typecheck them against the option's type
- for `literalExpression`s, check that they're valid Nix expressions (how do we deal with [multiple example values](https://github.com/NixOS/nixpkgs/blob/300226261fe5bcabb070a68c1a837e6938566370/nixos/modules/services/development/jupyter/kernel-options.nix#L12-L15)?)
- for `literalDocBook`, maybe check they're valid DocBook?

The first check could apply to `default`, `defaultText`(?) and `example` while the last two apply to `defaultText` and `example` only.
