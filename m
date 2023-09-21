From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc48: remove
Date: Thu, 21 Sep 2023 10:19:35 +0000
Message-ID: <256328.c1729282003@nixpkgs.nixlore.dev>
In-Reply-To: <256328@nixpkgs.nixlore.dev>
References: <256328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256328#issuecomment-1729282003
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Release-manager's wiki [is very conservative](https://nixos.github.io/release-wiki/Feature-Freeze-Announcement.html#pre-release-cleanup):
> 
> > Attributes that can also be safely removed are packages that were broken for more than 2 years.

Thanks for that link!
The other bullet in on that page advises that packages for software releases that are past their EOL date should also be removed. Imho the term EOL is a bit unfortunate in this case, because EOL usually relates to a product, but I don't know how to interpret it for a community driven project such as GCC.
If we take "End Of Maintenance" instead that happened 8 years ago.

> To be fair, the old pinned versions are dropped faster, and the question is probably whether `gcc48` should be handled as a package or as a now-less-necessary version of `gcc`.

It seems like a good idea to distinguish it like that.
As a package we can look at other central packages, the linux kernel is the first that comes to my mind.
About it being necessary the only case that I can think of is bootstrap, but the regular bootstrap tarball has long been moved past that. The minimal bootstrap has it's own expression for gcc4.6, and I'd be surprised if there were plans to consolidate with the regular gcc expression (@emilytrau please correct me on that).
