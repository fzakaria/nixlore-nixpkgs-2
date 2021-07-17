From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: cleanup of "inherit version;"
Date: Sat, 17 Jul 2021 19:11:54 +0000
Message-ID: <130469.rc671733087@nixpkgs.nixlore.dev>
In-Reply-To: <130469.patch.87316d778be9@nixpkgs.nixlore.dev>
References: <130469@nixpkgs.nixlore.dev> <130469.patch.87316d778be9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130469#discussion_r671733087
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbladeRF/default.nix b/pkgs/development/libraries/libbladeRF/default.nix
> @@ -23,6 +12,14 @@ in stdenv.mkDerivation {
> [...]
> +  # fetch submodule
> +  noos = fetchFromGitHub {
> +    owner = "analogdevicesinc";
> +    repo = "no-OS";
> +    rev = "0bba46e6f6f75785a65d425ece37d0a04daf6157";
> +    sha256 = "0is79dhsyp9xmlnfdr1i5s1c22ipjafk9d35jpn5dynpvj86m99c";
> +  };
> +

This should stay in the let in to not accidental turn into an env variable when being left unused.
