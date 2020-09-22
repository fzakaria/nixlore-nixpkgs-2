From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qrupdate: refactor, and assert blas && lapack compatibility
Date: Tue, 22 Sep 2020 23:33:19 +0000
Message-ID: <98499.rc493090270@nixpkgs.nixlore.dev>
In-Reply-To: <98499.patch.81093774683e@nixpkgs.nixlore.dev>
References: <98499@nixpkgs.nixlore.dev> <98499.patch.81093774683e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98499#discussion_r493090270
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qrupdate/default.nix b/pkgs/development/libraries/qrupdate/default.nix
> @@ -3,25 +3,35 @@
> [...]
> -    '';
> +  preBuild =
> +    # Check that blas and lapack are compatible
> +    assert (blas.isILP64 == lapack.isILP64);
> +  # We don't have structuredAttrs yet implemented, and we need to use space
> +  # seprated values in makeFlags, so only this works.
> +  ''
> +    makeFlagsArray=(

It is better to append to the list, in case some hook already added values.
