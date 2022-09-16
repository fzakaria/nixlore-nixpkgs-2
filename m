From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-nix: add support for powershellgallery.com OData API (#190202)
Date: Fri, 16 Sep 2022 01:16:23 +0000
Message-ID: <190219.c1248806146@nixpkgs.nixlore.dev>
In-Reply-To: <190219@nixpkgs.nixlore.dev>
References: <190219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190219#issuecomment-1248806146
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IvarWithoutBones, first:

- Thank you for the review! I'm just skimming it right now, but will be going through it in detail (and making adjustments in accordance with your feedback) over the course of the weekend, if not the coming days.
- I'm very glad to learn about the existence of `xq`, and will be happy to switch over to using it.
- I'll see about splitting out the changes into smaller commits over the course of the weekend.
- With respect to `set -e`, I'd argue that inconsistent error-checking is worse than no error-checking _to the extent that it displaces manually-written error handling_. If using `set -e` makes folks skip using `|| exit` and `|| return` (and not look for use of those constructs during review), it leaves less error-handling (and less reliable error-handling) than there would be were it explicit. (Increased portability concerns are an additional issue, but not quite as big of a deal here, where nixpkgs offers some guaranteed limiting which versions of bash can be used at runtime; still, having a long history of instability in `set -e`'s runtime behavior also makes it difficult for someone to do desk-checking with firm knowledge of how any given release will behave: at some point, the compatibility matrix just gets too big to keep in one's head, as demonstrated @ https://www.in-ulm.de/~mascheck/various/set-e/).
  But insofar as you're the primary maintainer here, I'll honor your views if you hold them firmly.
