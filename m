From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtsam: init at 4.3.0
Date: Thu, 12 Nov 2026 17:37:39 +0000
Message-ID: <550188.rc4554055570@nixpkgs.nixlore.dev>
In-Reply-To: <550188.patch.64e591348c6d@nixpkgs.nixlore.dev>
References: <550188@nixpkgs.nixlore.dev> <550188.patch.64e591348c6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550188#discussion_r4554055570
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261112173739.jrbuEYHRLMbJPOGT468TyHbR0AD-9L9R27eKKnVhygo@z>

> diff --git a/pkgs/by-name/gt/gtsam/package.nix b/pkgs/by-name/gt/gtsam/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  meta = {
> +    description = "Library for smoothing and mapping using factor graphs and Bayes networks";
> +    longDescription = ''
> +      GTSAM is a C++ library that implements smoothing and mapping (SAM) in robotics and vision, using Factor Graphs and Bayes Networks as the underlying computing paradigm rather than sparse matrices.
> +    '';
> +    homepage = "https://gtsam.org/";
> +    changelog = "https://github.com/borglab/gtsam/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.bsd3;

Spectra and METIS are currently built in this derivation and are licensed under the licenses MPL2 and Apache-2.0 (https://github.com/borglab/gtsam/blob/develop/LICENSE), which should be included here. Once the derivation uses versions of those from Nixpkgs, the code built by this derivation is purely BSD 3-clause and this can stay as is.
