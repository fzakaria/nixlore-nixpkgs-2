From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change all packages from "name" to "pname"+"version", remove all uses of meta.version and meta.tag
Date: Wed, 05 Oct 2022 09:45:22 +0000
Message-ID: <103997.c1268201789@nixpkgs.nixlore.dev>
In-Reply-To: <103997@nixpkgs.nixlore.dev>
References: <103997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103997#issuecomment-1268201789
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A true solution IMO would be having fetchers support pname & version or just leaving them alone, rather than using `stdenvNoCC.mkDerivation`

https://github.com/NixOS/nixpkgs/pull/194425

> Is there any advantage in using a pure `fetchurl` solution instead of `stdenvNoCC.mkDerivation`? Is it faster somehow?

We are only using one fixed output derivation instead of two where the second just copies files around. Every derivation has a small overhead which we can save here. Also it makes it easier to rebuild FODs to see if the extra script they are using still works.
