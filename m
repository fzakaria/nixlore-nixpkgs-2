From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fpattern: init at 1.9
Date: Mon, 03 Jul 2023 05:35:48 +0000
Message-ID: <240569.rc1250265626@nixpkgs.nixlore.dev>
In-Reply-To: <240569.rc1249055170@nixpkgs.nixlore.dev>
References: <240569@nixpkgs.nixlore.dev> <240569.rc1249055170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240569#discussion_r1250265626
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fpattern/default.nix b/pkgs/development/libraries/fpattern/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  version = "1.9";
> +  pname = "fpattern";
> +  outputs = [ "out" "dev" ];
> +
> +  src = fetchFromGitHub {
> +    owner = "Loadmaster";
> +    repo = finalAttrs.pname;

I'm thankful for the guidance, but if this is the chosen pattern then it seems like a missed opportunity to bring in a linter during PR evaluation or to go further and update the existing files as seems to be occurring in PRs [such as this](https://github.com/NixOS/nixpkgs/pull/239264/files). Otherwise the volume of the bad implementations will outweigh comments such as these.

Here's the PR to fix: https://github.com/NixOS/nixpkgs/pull/241217

Thanks again to both of you for your time.
