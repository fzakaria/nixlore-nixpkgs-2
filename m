From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yosys: add support for loading plugins, revert symbiflow changes
Date: Sat, 16 Jan 2021 00:28:14 +0000
Message-ID: <109461.c761272550@nixpkgs.nixlore.dev>
In-Reply-To: <109461@nixpkgs.nixlore.dev>
References: <109461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109461#issuecomment-761272550
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And it's not like anyone is going to keel over if flex is in buildInputs instead of nativeBuildInputs.

It's been a long term goal for us to switch `strictDeps = true;`, which would mean that buildInputs would stop adding items to `PATH`. So doing something like `pkgsCross.aarch64-multiplatform.<pkg>` would fail. In this view, @SuperSandro2000's suggestions can be considered "more correct, and aligned with best practices".

Although some of the suggestions can seem as nit-picky, nixpkgs is huge, and having more consistency across packages does enable the ability to parse the packages more easily.
