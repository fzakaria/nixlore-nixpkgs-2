From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/types.nix: listOf.check needs to check the elements
Date: Sun, 05 Jun 2022 07:43:35 +0000
Message-ID: <173568.c1146758022@nixpkgs.nixlore.dev>
In-Reply-To: <173568@nixpkgs.nixlore.dev>
References: <173568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173568#issuecomment-1146758022
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So unless I am missing something very obvious I don't see why this PR got this far at all?

The main motivation for this PR was checking the `meta` blocks, where people are currently able to commit things like `meta = { maintainers = [ 1 "doorknob" false ]; }` without any complaints from OfBorg.

In any case, my takeaway from this whole discussion is approximately: "nixpkgs can't typecheck its `meta` blocks because of something in nixos", which seems like a layering violation to me... but I've learned to accept that some of those just aren't worth fixing.

Additional context, if helpful: I use "NixpkgsOS" rather than NixOS.  Perhaps I lack perspective because of that.
