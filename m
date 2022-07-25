From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apple-m1 compiler optimisations for aarch64-darwin?
Date: Mon, 25 Jul 2022 08:24:22 +0000
Message-ID: <166401.c1193740164@nixpkgs.nixlore.dev>
In-Reply-To: <166401@nixpkgs.nixlore.dev>
References: <166401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166401#issuecomment-1193740164
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thefloweringash fno-common migration is merged. Does that mean we can upgrade llvm to 12 (or higher?) for aarch64-darwin?

I don't know of any significant blockers.

> Main blocker rn would be we can't upgrade the LLVM in the bootstraptools currently, relevant information linked from [this PR](https://github.com/NixOS/nixpkgs/pull/182058).

Hopefully we don't have to update the bootstrap tools to update to a new version of llvm. The main part I don't know how to handle is the contents of this issue. For llvm that supports it, we want to use "apple-m1", but while bootstrapping from the older version (and presumably also for gcc) we'd need to provide a string the compiler understands.
