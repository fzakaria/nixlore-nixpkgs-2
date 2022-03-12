From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] invidious: unstable-2021-11-08 -> unstable-2022-03-16
Date: Sat, 12 Mar 2022 02:47:14 +0000
Message-ID: <150898.c1065796157@nixpkgs.nixlore.dev>
In-Reply-To: <150898@nixpkgs.nixlore.dev>
References: <150898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150898#issuecomment-1065796157
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested this by cherry-picking this PR, enabling `services.invidious.enable`, going to `localhost:3000` and doing any search. Unfortunately this runs into this issue, which makes it essentially unusable: https://github.com/iv-org/invidious/issues/2753

Title: `SSL_connect: error:1000007d:SSL routines:OPENSSL_internal:CERTIFICATE_VERIFY_FAILED (OpenSSL::SSL::Error)`
Date: `2022-03-12T02:41:05Z`
Route: `/search?q=aoeu`
Version: `2022.03.07-440549f @ master`

Backtrace
```
SSL_connect: error:1000007d:SSL routines:OPENSSL_internal:CERTIFICATE_VERIFY_FAILED (OpenSSL::SSL::Error)
  from /nix/store/wpiwbvbcia4w9qlmdcbdvwkiqavxcg7l-invidious-unstable-2022-03-07/bin/invidious in &#39;??&#39;
  from /nix/store/wpiwbvbcia4w9qlmdcbdvwkiqavxcg7l-invidious-unstable-2022-03-07/bin/invidious in &#39;??&#39;
  from /nix/store/wpiwbvbcia4w9qlmdcbdvwkiqavxcg7l-invidious-unstable-2022-03-07/bin/invidious in &#39;??&#39;
  from /nix/store/wpiwbvbcia4w9qlmdcbdvwkiqavxcg7l-invidious-unstable-2022-03-07/bin/invidious in &#39;??&#39;
  from /nix/store/wpiwbvbcia4w9qlmdcbdvwkiqavxcg7l-invidious-unstable-2022-03-07/bin/invidious in &#39;??&#39;
  from /nix/store/wpiwbvbcia4w9qlmdcbdvwkiqavxcg7l-invidious-unstable-2022-03-07/bin/invidious in &#39;??&#39;
  from /nix/store/wpiwbvbcia4w9qlmdcbdvwkiqavxcg7l-invidious-unstable-2022-03-07/bin/invidious in &#39;??&#39;
  from /nix/store/wpiwbvbcia4w9qlmdcbdvwkiqavxcg7l-invidious-unstable-2022-03-07/bin/invidious in &#39;??&#39;
  from /nix/store/wpiwbvbcia4w9qlmdcbdvwkiqavxcg7l-invidious-unstable-2022-03-07/bin/invidious in &#39;??&#39;
  from /nix/store/wpiwbvbcia4w9qlmdcbdvwkiqavxcg7l-invidious-unstable-2022-03-07/bin/invidious in &#39;??&#39;
  from /nix/store/wpiwbvbcia4w9qlmdcbdvwkiqavxcg7l-invidious-unstable-2022-03-07/bin/invidious in &#39;??&#39;
  from /nix/store/wpiwbvbcia4w9qlmdcbdvwkiqavxcg7l-invidious-unstable-2022-03-07/bin/invidious in &#39;??&#39;
  from /nix/store/wpiwbvbcia4w9qlmdcbdvwkiqavxcg7l-invidious-unstable-2022-03-07/bin/invidious in &#39;??&#39;
  from /nix/store/wpiwbvbcia4w9qlmdcbdvwkiqavxcg7l-invidious-unstable-2022-03-07/bin/invidious in &#39;??&#39;
  from /nix/store/wpiwbvbcia4w9qlmdcbdvwkiqavxcg7l-invidious-unstable-2022-03-07/bin/invidious in &#39;??&#39;
  from /nix/store/wpiwbvbcia4w9qlmdcbdvwkiqavxcg7l-invidious-unstable-2022-03-07/bin/invidious in &#39;??&#39;
  from /nix/store/wpiwbvbcia4w9qlmdcbdvwkiqavxcg7l-invidious-unstable-2022-03-07/bin/invidious in &#39;??&#39;
  from /nix/store/wpiwbvbcia4w9qlmdcbdvwkiqavxcg7l-invidious-unstable-2022-03-07/bin/invidious in &#39;??&#39;
  from /nix/store/wpiwbvbcia4w9qlmdcbdvwkiqavxcg7l-invidious-unstable-2022-03-07/bin/invidious in &#39;??&#39;
  from /nix/store/wpiwbvbcia4w9qlmdcbdvwkiqavxcg7l-invidious-unstable-2022-03-07/bin/invidious in &#39;??&#39;
  from /nix/store/wpiwbvbcia4w9qlmdcbdvwkiqavxcg7l-invidious-unstable-2022-03-07/bin/invidious in &#39;??&#39;
  from /nix/store/wpiwbvbcia4w9qlmdcbdvwkiqavxcg7l-invidious-unstable-2022-03-07/bin/invidious in &#39;??&#39;
  from /nix/store/wpiwbvbcia4w9qlmdcbdvwkiqavxcg7l-invidious-unstable-2022-03-07/bin/invidious in &#39;??&#39;
  from ???
```
This doesn't happen with the old version without this PR, so this is a regression :/
