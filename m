From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clickhouse does not get built by Hydra
Date: Sat, 24 Jul 2021 15:59:43 +0000
Message-ID: <130101.c886072259@nixpkgs.nixlore.dev>
In-Reply-To: <130101@nixpkgs.nixlore.dev>
References: <130101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130101#issuecomment-886072259
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm very sorry, but I'm going to stop working on this. My main motivation was to get plausible building on Hydra again, but my knowledge on clickhouse internals is far too limited.

The thing is, with a system-llvm you have to set some additional flags (https://github.com/ClickHouse/ClickHouse/blob/v21.3.14.1-lts/cmake/find/llvm.cmake#L47-L53) which in turn cause some linking errors: https://gist.github.com/Ma27/d8ee175e8581286b75ca59198fa772af.

WIth the latest stable (`v21.7.4.18-stable`) we can't even use a third-party llvm anymore: https://github.com/ClickHouse/ClickHouse/blob/v21.7.4.18-stable/cmake/find/llvm.cmake#L12-L14

Of course, we could disable the features that require llvm, btu I don't think that this is a viable option.

My hackery can be found at https://git.mbosch.me/ma27/clickhouse-experiments in case someone's interested.
