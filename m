From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sapling: init at 0.1.20221118-210929-cfbb68aa
Date: Fri, 09 Dec 2022 15:46:17 +0000
Message-ID: <201798.c1344463636@nixpkgs.nixlore.dev>
In-Reply-To: <201798@nixpkgs.nixlore.dev>
References: <201798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201798#issuecomment-1344463636
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, I might have been wrong here, but — my understanding here was that generally it's _ok_ if Python code is vendored from upstream to some extent, but it _can't_ be exposed as any sort of package for downstream Python package consumers; i.e. you shouldn't be able to import `sapling` as a `propagatedBuildInput` into a python package (since it would then propagate its vendored packages into downstream consumers, which could cause conflicts.) You can't have two versions of one package, in other words.

This would definitely cause issues due to how bad pip handles this and is not allowed to be done.

> Another way of putting it is like this — if they instead simply checked all the "python dependencies" into a directory under `vendor/` in their subtree, we wouldn't even be having this discussion I suspect

If someone would have checked the upstream repo and found this probably, too because as a Distro we don't favor vendoring

> Presumably it's somewhere in-between

Add cases like "upstream version pinning cannot be trusted because it pins 2 year old cryptography versions because they require rust to build now" which is not an issue for us.
