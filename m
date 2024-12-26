From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv/generic: Fix generic builder lints
Date: Thu, 26 Dec 2024 19:15:03 +0000
Message-ID: <147448.c2563039264@nixpkgs.nixlore.dev>
In-Reply-To: <147448@nixpkgs.nixlore.dev>
References: <147448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147448#issuecomment-2563039264
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the core-most file in the stdenv, as I understand it.

Based on what happened with https://github.com/NixOS/nixpkgs/pull/330751, I suspect this will have widespread breakage, due to both unset variables and due to errexit.

Since Nix paths can't have spaces, the quotation marks around paths are just fine with or without.

I do like tightening the requirements for how Bash is written in the stdenv, so I'm amenable to something in this direction, but at the moment without a big old build of "most packages" to suss out the impact of taking this (which really takes a build farm) it seems unwise to attempt it without a _team_ effort to fix up nixpkgs and communicate the new normal to the ecosystem.

What do others think? @wolfgangwalther, @mitchallain in particular who have wrestled with this before.
