From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unexpected dependencies when building docker image
Date: Thu, 20 Jan 2022 18:31:46 +0000
Message-ID: <155924.c1017800848@nixpkgs.nixlore.dev>
In-Reply-To: <155924@nixpkgs.nixlore.dev>
References: <155924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155924#issuecomment-1017800848
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use `haskell.lib.compose.justStaticExecutables` to achieve this which will discard everything except the binary which links against all Haskell dependencies statically.

The library needs to reference e. g. GHC as you need all libraries the library when linking against the library and `base` is bundled with GHC.
