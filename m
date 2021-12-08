From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] treewide: more defaultText for options
Date: Wed, 08 Dec 2021 20:36:13 +0000
Message-ID: <148785.c989175738@nixpkgs.nixlore.dev>
In-Reply-To: <148785@nixpkgs.nixlore.dev>
References: <148785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148785#issuecomment-989175738
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there something (now or in the future) that can check whether all options have a constant `default`/`defaultText`?

pretty much, #149532 introduces hard failures for non-constant documentation attributes in the cached part of the docs build. the uncached part is unrestricted, and we haven't found a satisfying way of making `defaultText` mandatory without also breaking interpolations like `${cfg.package.version}` in description texts :/
