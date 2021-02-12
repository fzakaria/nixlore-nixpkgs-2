From: "limeytexan" <limeytexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: build cargoDeps with `pname`
Date: Fri, 12 Feb 2021 12:06:19 +0000
Message-ID: <112764.c778156741@nixpkgs.nixlore.dev>
In-Reply-To: <112764@nixpkgs.nixlore.dev>
References: <112764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112764#issuecomment-778156741
X-GitHub-Login: limeytexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We had this issue (at least) twice before, where there was a change invalidated all `cargoSha256` attributes. This is a problem for third-party repositories:
>
> * Their existing hashes are invalidated when packages are built against nixpkgs-unstable/master.
> * Repositories that target both nixpkgs 20.09 and nixpkgs-stable, need two `cargoSha256`s, conditional on nixpkgs <= 20.09 and later.

Understood - thanks for the background. I see this as a really good reason to avoid patches which trigger a "treewide" recalculation of `cargoSha256` attributes, but is there any thing specifically I need to do in this instance by way of this PR? Sorry if I'm missing something obvious - thanks!
