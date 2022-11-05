From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/doc: render option values using `lib.generators.toPretty`
Date: Sat, 05 Nov 2022 16:18:27 +0000
Message-ID: <199363.r1169428282@nixpkgs.nixlore.dev>
In-Reply-To: <199363@nixpkgs.nixlore.dev>
References: <199363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199363#pullrequestreview-1169428282
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looks reasonable, but we'd still rather not convert everything to text in nix. the generated manual does look a lot better on composite defaults though, so that's a big plus. might be worth it to make the average docs better, even if more advanced systems would have to re-parse examples.

> This should allow us to mostly get rid of the [defaultText for packages]

not really, since `pkgs` is a throw thunk in the lazy module docs build. might be better to use `mkPackageOption` instead for options referring to packages since that takes care of the duplication.

Reviewed-by: pennae <pennae@users.noreply.github.com>
