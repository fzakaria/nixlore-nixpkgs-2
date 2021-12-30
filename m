From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "babashka: 0.7.0 -> 0.7.2"
Date: Thu, 30 Dec 2021 02:00:39 +0000
Message-ID: <152637.c1002840711@nixpkgs.nixlore.dev>
In-Reply-To: <152637@nixpkgs.nixlore.dev>
References: <152637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152637#issuecomment-1002840711
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error log: http://ix.io/3JZW

It seems clear to me that `babashka` is trying to download `clojure-tools` for `deps.clj`, but this will fail since in Nix, during build phase, we have no access to internet.

I don't think `clojure-lsp` tests use anything that actually needs `deps.clj` (for example, an external dependency), but maybe @ericdallo can confirm. Keep in mind that on Babashka 0.7.0, the current version of `clojure-lsp` we have on `master` (`2021.11.02-15.24.47`) used to work, so this is some change introduced on 0.7.2 release.

CC @borkdude.
