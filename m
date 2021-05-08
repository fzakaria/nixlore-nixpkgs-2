From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing-python.nix: Add skipFormatter
Date: Sat, 08 May 2021 14:39:24 +0000
Message-ID: <122197.r654997723@nixpkgs.nixlore.dev>
In-Reply-To: <122197@nixpkgs.nixlore.dev>
References: <122197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122197#pullrequestreview-654997723
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As of now, this only adds an option that does exactly the same as the already existing one.

`black` does more than linting, yes. [Last September](https://github.com/NixOS/nixpkgs/issues/72964#issuecomment-687615419) it was proposed to switch from black to to a more permissive (only-)linter.

I don't think adding another option (`skipFormatter`) that currently does exactly the same as `skipLint` will help out of this confusion.

IMHO, we should keep `skipLint`, but use a linter that doesn't format, at least not enforce the line length (due to the nix interpolation we do).
