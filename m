From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl - add wrapper with output derivation overridable
Date: Mon, 14 Feb 2022 01:12:52 +0000
Message-ID: <158018.c1038520328@nixpkgs.nixlore.dev>
In-Reply-To: <158018@nixpkgs.nixlore.dev>
References: <158018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158018#issuecomment-1038520328
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It wouldn't be any more breaking than the originally proposed solution, AFAICT.

The originally proposed solution adds an `override` attribute to the fetcher results, but this attribute does not currently exist, and so the addition of this attribute should not break anything.

> I don't understand where the performance regression comes from, since I assume it would only cost us where we actually use `override`?

From a memory standpoint, making the fetcher overridable means persisting the original arugments to the fetcher so they can't be GC'd. I don't know how much of a difference that should make under normal use though.

@roberth #158968 was measuring the cost of making `fetchFromGitHub` overridable. This presumably has a lower impact than making `fetchurl` itself overridable as `fetchurl` is used for more than just `fetchFromGitHub`, though I still wouldn't expect it to be awful.
