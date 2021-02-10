From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $SOURCE_DATE_EPOCH is always 1 if `src=` points to a local directory
Date: Wed, 10 Feb 2021 19:27:30 +0000
Message-ID: <112595.c776958408@nixpkgs.nixlore.dev>
In-Reply-To: <112595@nixpkgs.nixlore.dev>
References: <112595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112595#issuecomment-776958408
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see, but "interpolation of path object" is not mandatory. The src does not have to be transferred via Nix Store or NAR archives.

Behaviour of nixlang paths is design choice to ensure that the instantiations hash all inputs and the builds are reproducible. There is no special handling for the `src` attribute, you can always pass an impure path as a string ```src = "/path/to/foo"``` like you did to implement your `tarballDir`. That will not work in sandbox and in remote builds.
