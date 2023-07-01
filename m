From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove the `dontUnpack` flag from `mkDerivation` and make `src` optional.
Date: Sat, 01 Jul 2023 18:39:23 +0000
Message-ID: <240940.c1616042798@nixpkgs.nixlore.dev>
In-Reply-To: <240940@nixpkgs.nixlore.dev>
References: <240940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240940#issuecomment-1616042798
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dontUnpack` is for disabling the `unpackPhase`, just like all the other `dontX` variables are for disabling the `X` phase. It does not necessarily mean there is no `src`, in fact if you grep for `dontUnpack` in nixpkgs you'll find lots of packages whose `src` is a simple file that does not require unpacking.

You may have a point that not specifying `src` or `srcs` should maybe disable the unpack phase instead of causing an error, although that's probably also debatable (at least I don't think either behaviour causes "unneeded cognitive load").
