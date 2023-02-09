From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: playwright
Date: Thu, 09 Feb 2023 07:12:44 +0000
Message-ID: <215450.c1423737899@nixpkgs.nixlore.dev>
In-Reply-To: <215450@nixpkgs.nixlore.dev>
References: <215450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215450#issuecomment-1423737899
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way to make nix use the [Microsoft playwright github repo](https://github.com/microsoft/playwright) to install directly onto NixOS?
> Can we create a single default.nix and offer to add it to the Microsoft repo?

That would be what's called an [IFD](https://nixos.wiki/wiki/Import_From_Derivation), which is not allowed in the Nixpkgs repository because it hinders parallelism while building.

>  I think the current version of playwright on nix is the Python wrapped version?

That's correct.

> but I think playwright should be a standalone package in Nix

We've actually had this discussion before: https://github.com/NixOS/nixpkgs/pull/184511#issuecomment-1236400428. Personally, I still don't think there's a need to split up the package any further than it already is. Correct me if I'm wrong, but Python shouldn't be a dependency on `playwright.browsers` (at least not on Linux, on Darwin it's a build-time dependency). So you can still set the environment variable as a described in your other issue when using the JavaScript library.
