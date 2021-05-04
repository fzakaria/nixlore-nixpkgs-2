From: "talw" <talw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cereal: add patch for CVE-2020-11105
Date: Tue, 04 May 2021 06:49:14 +0000
Message-ID: <121574.rc625544039@nixpkgs.nixlore.dev>
In-Reply-To: <121574.rc625154997@nixpkgs.nixlore.dev>
References: <121574@nixpkgs.nixlore.dev> <121574.rc625154997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121574#discussion_r625544039
X-GitHub-Login: talw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cereal/default.nix b/pkgs/development/libraries/cereal/default.nix
> @@ -12,7 +12,20 @@ stdenv.mkDerivation rec {
> [...]
> +    # https://nvd.nist.gov/vuln/detail/CVE-2020-11105
> +    # serialized std::shared_ptr variables cannot always be expected to
> +    # serialize back into their original values. This can have any number of
> +    # consequences, depending on the context within which this manifests.
> +    (fetchpatch {
> +      name = "CVE-2020-11105.patch";
> +      url =
> +        "https://github.com/USCiLab/cereal/commit/3e8b9cab82dc4a596dc3bcfe7437946395ad782b.patch";

Thanks @SuperSandro2000 

It is probably a `nixfmt` quirk due to line length limit.

Applied your suggestion.
