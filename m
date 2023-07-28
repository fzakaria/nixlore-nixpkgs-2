From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfsprogs: removed unneeded make configure invocation and build inputs
Date: Fri, 28 Jul 2023 16:46:16 +0000
Message-ID: <233765.c1655994091@nixpkgs.nixlore.dev>
In-Reply-To: <233765@nixpkgs.nixlore.dev>
References: <233765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233765#issuecomment-1655994091
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that case you might need to pull `libtool` and other dev-only depends (autoconf? automake? autoreconf hook?) explicitly as well. Those are usually done via `xfsprogs.overrideAttrs(oa: { nativeBuildInputs = oa.nativeBuildInputs ++ [ libtool ... ]; }` (just like `src`).
