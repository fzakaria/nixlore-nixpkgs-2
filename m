From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php74: 7.4.25 -> 7.4.26, php80: 8.0.12 -> 8.0.13
Date: Fri, 19 Nov 2021 22:03:52 +0000
Message-ID: <146488.c974502274@nixpkgs.nixlore.dev>
In-Reply-To: <146488@nixpkgs.nixlore.dev>
References: <146488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146488#issuecomment-974502274
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think the dom issue is that problematic. It complained before so either this tests really needs dom functions, in which case it should be skipped [like this](https://github.com/php/php-src/blob/php-8.0.13/ext/xmlreader/tests/expand.phpt#L5), or the error is caused by something else.

Either way, we cannot build dom support out because it will significantly reduce functionality.

We either should figure out why the test fails and fix that or skip it. And ideally, we would also make `internalDeps` available during build and tests so that it does not complain and we can drop the define flag.
