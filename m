From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clickhouse does not get built by Hydra
Date: Wed, 14 Jul 2021 01:11:28 +0000
Message-ID: <130101.c879506170@nixpkgs.nixlore.dev>
In-Reply-To: <130101@nixpkgs.nixlore.dev>
References: <130101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130101#issuecomment-879506170
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if there is a way to reduce this somehow?

A big submodule of clickhouse is `llvm`, which according to [their docs](https://github.com/ClickHouse-Extras/llvm/tree/8f24d507c1cfeec66d27f48fe74518fd278e2d25):

> Allows to bundle LLVM inside ClickHouse repository. This is intended for reproducible builds, that continue to work regardless to changes of compile options and ABI changes.

> The usage of this repository is not necessarily.

Not compiling `llvm` as part of clickhouse would also save a lot of build time.
