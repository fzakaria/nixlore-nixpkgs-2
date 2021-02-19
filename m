From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: etc
Date: Fri, 19 Feb 2021 16:49:20 +0000
Message-ID: <113661.rc579326519@nixpkgs.nixlore.dev>
In-Reply-To: <113661.patch.096640eb24e3@nixpkgs.nixlore.dev>
References: <113661@nixpkgs.nixlore.dev> <113661.patch.096640eb24e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113661#discussion_r579326519
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/versions.nix b/lib/versions.nix
> @@ -35,15 +40,69 @@ rec {
> [...]
> +      => false
> +  */
> +  isGe = opTruncate versionAtLeast;
> +  isGt = opTruncate (flip versionOlder);
> +  isLe = opTruncate (flip versionAtLeast);
> +  isLt = opTruncate versionOlder;
> +  isEq = opTruncate preds.equal;
> +  range = low: high: preds.inter (versions.isGe low) (versions.isLe high);

I find the naming here pretty confusing and it is non obvious to a reader in another file that the version number gets truncated before the predicate is applied.

Also what is the exact motivaton for this `versionAtLeast` etc. can [already deal with versions of different lengths](https://nixos.org/manual/nix/stable/#ssec-version-comparisons).
