From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] closureInfo: disallow substitutes, instead of only prefering local build
Date: Thu, 24 Jun 2021 12:42:21 +0000
Message-ID: <123943.r691704204@nixpkgs.nixlore.dev>
In-Reply-To: <123943@nixpkgs.nixlore.dev>
References: <123943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123943#pullrequestreview-691704204
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Nothing prevents a subsequent derivation, like the one that builds the image, from incorporating the output of `closureInfo`, causing it to be substitutable. So while this may help with the symptoms you're experiencing, it is not a general solution.

This derivation exacerbates _all_ reproducibility problems, which no-one expects a derivation to do. For this reason, this functionality must only be used in derivations that produce no references to the original paths; instead incorporating all paths in an image (or similar). After all that's the only way to guarantee a consistent output. (a locally built path with unreproducible output may exist before substituting the derivation with the `closureInfo` dependency)

I would suggest replacing it by a hash- and size-free variant such as `writeReferencesToFile` wherever possible. That function only writes all closure paths and doesn't exacerbate reproducibility problems. The remaining use cases, hopefully only image building derivations, don't benefit at all from having this dangerous logic in a separate derivation. Perhaps its (limited) logic can be provided as a script instead, with some clear warnings that any derivations using it must not reference the original paths.
