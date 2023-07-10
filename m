From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.stdenv: allow `patchShebangs` during the bootstrap
Date: Mon, 10 Jul 2023 13:18:58 +0000
Message-ID: <242519.c1628943186@nixpkgs.nixlore.dev>
In-Reply-To: <242519@nixpkgs.nixlore.dev>
References: <242519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242519#issuecomment-1628943186
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about the delayed response. I was asleep at the time these comments were posted.

> The [failure](https://hydra.nixos.org/build/226934217/nixlog/2/tail) in `texlive.bin.core-big` is fixed by this as well?

If it’s due to icu, then I expect it to be fixed. The `icu-config` script was messed up. This PR also fixes any other scripts (like `xml2-config` from libxml2) that were provided by the derivations built during the bootstrap.

> The failure does happen soon after running icu-config, but the error messages are weird. Could this be cheap for you to run, as you have stuff in cache?

I’m building it now and will report back.
