From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv/generic: Fix generic builder lints
Date: Fri, 26 Nov 2021 02:22:19 +0000
Message-ID: <147448.rc757191654@nixpkgs.nixlore.dev>
In-Reply-To: <147448.rc757187819@nixpkgs.nixlore.dev>
References: <147448@nixpkgs.nixlore.dev> <147448.rc757187819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147448#discussion_r757191654
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/builder.sh b/pkgs/stdenv/generic/builder.sh
> @@ -1,10 +1,12 @@
> +set -o errexit -o noclobber -o nounset

Yes, repeated `> foo`s would fail. I'd consider that a code smell (why clobber a file during a single build?), but I guess we'll see if that happens.

IMO `set -o errexit -o pipefail -o nounset` is readable, while `set -eou pipefail` is not. Also, `set -eou pipefail` is not actually what you want, it's `set -euo pipefail`, so it's easier to get wrong :wink: .
