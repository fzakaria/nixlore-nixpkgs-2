From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv/generic: Fix generic builder lints
Date: Fri, 26 Nov 2021 02:06:08 +0000
Message-ID: <147448.rc757187819@nixpkgs.nixlore.dev>
In-Reply-To: <147448.patch.e1b138da7f90@nixpkgs.nixlore.dev>
References: <147448@nixpkgs.nixlore.dev> <147448.patch.e1b138da7f90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147448#discussion_r757187819
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/builder.sh b/pkgs/stdenv/generic/builder.sh
> @@ -1,10 +1,12 @@
> +set -o errexit -o noclobber -o nounset

I don't think we can enable noclobber. If I understand the bash man correct then this would make every valid use case where you are overriding a file with a redirect fail.

---

Question: Why are we no using the short options? At least in my impression ``set -eou pipefail`` is pretty well known compared to ``set -o errexit -o pipefail -o nounset``.
