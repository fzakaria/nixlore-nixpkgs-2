From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-c: unvendor curl dependency
Date: Sun, 22 Aug 2021 10:49:43 +0000
Message-ID: <135030.c903249269@nixpkgs.nixlore.dev>
In-Reply-To: <135030@nixpkgs.nixlore.dev>
References: <135030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135030#issuecomment-903249269
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason I was asking for the particular crate, is that usually curl-sys is a dependency of a dependency. For those you can't pass feature flags to influence compilation. So in my experience it depends what the crate using curl-sys as a direct dependency is doing. I haven't found any convenient escape hatches like the OPENSSL_NO_VENDOR.
I remember asking for something similar for curl and never getting an answer.
In vector for example https://github.com/timberio/vector/blob/master/Cargo.lock#L1694
Vector -> httpmock -> isahc -> curl -> curl-sys
isahc is nice enough to let you specify a feature to choose vendor or not of curl-sys, however httpmock does not give you such a feature. So in vector, as far as I know you have no way to specify what you want.
I was actually wondering how many rust packages will be able to use that.

Nonetheless, the change looks good. If curl is not used it just won't be part of the propagated dependencies, so I don't think this is harmful. It's potentially beneficial, how much is still an open question.

So LGTM on my side.
