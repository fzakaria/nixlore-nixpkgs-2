From: "c3n21" <c3n21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: `verdaccio` npm registry
Date: Tue, 29 Apr 2025 10:02:49 +0000
Message-ID: <232762.c2838192892@nixpkgs.nixlore.dev>
In-Reply-To: <232762@nixpkgs.nixlore.dev>
References: <232762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232762#issuecomment-2838192892
X-GitHub-Login: c3n21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok this doesn't seem to be so easy.

In a nutshell, Verdaccio 6.1.2 doesn't use `pnpm` but `yarn`, and more specifically it uses `pnp` for module resolution, which doesn't seem to be supported in nixpkgs (see [my comment](https://github.com/NixOS/nixpkgs/pull/398441#issuecomment-2837603035)) so I can't follow the common pattern in nixpkgs to use yarn-berry to fetch the deps.

The current implementation in the PR uses [this](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md#adding-and-updating-javascript-packages-in-nixpkgs-javascript-adding-or-updating-packages) procedure to package verdaccio, which at least allows us to run it, but it breaks the pipeline because it seems to pull in python2.

Right now I'm waiting for further instructions from people more knowledgeable than me
