From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zola: 0.11.0 -> 0.12.0
Date: Sun, 06 Sep 2020 08:51:03 +0000
Message-ID: <97269.c687729157@nixpkgs.nixlore.dev>
In-Reply-To: <97269@nixpkgs.nixlore.dev>
References: <97269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97269#issuecomment-687729157
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My only question is if `RUSTONIG_SYSTEM_LIBONIG` is needed, but others will have more experience about this than me.

I think we should prefer dynamic linking and the crate only works with an environment variable. They don't add a `system` function as is commonly done by such crates:

https://github.com/rust-onig/rust-onig/blob/7610549966d95b984dc95cf71469d8fcada689d7/onig_sys/Cargo.toml#L31

Maybe it is worthwhile opening an issue upstream to ask them to make it possible to enable this with a feature as well? (Not that it would help us much in this case, since it would be a feature of a transitive dependency.)
