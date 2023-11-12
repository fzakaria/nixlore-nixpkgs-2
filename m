From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/customisation: add NoMkOverridable variants of callPackage
Date: Sun, 12 Nov 2023 18:57:57 +0000
Message-ID: <222950.c1807210856@nixpkgs.nixlore.dev>
In-Reply-To: <222950@nixpkgs.nixlore.dev>
References: <222950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222950#issuecomment-1807210856
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIUC, the purposes of `callPackage` are all of:
- Using `splicedPackages` (as opposed to unspliced)
- Adding overriding
  - specifically `override`
  - also `mkDerivation` overriding attrs, but only out of necessity, for multi layer overriding to be somewhat coherent.
- The same thing that lazyFunction does (#194514)

So by removing overriding, it seems that you could simplify all this by leaving `callPackage` untouched and instead implementing this variation with `lazyFunction` and `splicedPackages` instead. `callPackage` is already rather complicated, so that would be much nicer.
