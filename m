From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: 2020.3 -> 2021.8.0
Date: Mon, 06 Feb 2023 00:20:35 +0000
Message-ID: <214762.rc1096839540@nixpkgs.nixlore.dev>
In-Reply-To: <214762.patch.920acaedd0af@nixpkgs.nixlore.dev>
References: <214762@nixpkgs.nixlore.dev> <214762.patch.920acaedd0af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214762#discussion_r1096839540
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/default.nix b/pkgs/development/libraries/tbb/default.nix
> @@ -1,90 +1,40 @@
> [...]
> -  nativeBuildInputs = lib.optionals stdenv.isDarwin [
> -    fixDarwinDylibNames
> +  patches = [
> +    # Fix musl build
> +    (fetchpatch {
> +      url = "https://github.com/oneapi-src/oneTBB/pull/899/commits/493774eb57f9c424fc8907d137665e687861ad94.patch";
> +      hash = "sha256-kU6RRX+sde0NrQMKlNtW3jXav6J4QiVIUmD50asmBPU=";
> +    })

I wonder if we should vendor this patch (or maybe `fetchurl` another distro's copy) — it's not merged, so not a stable URL.  It could expire shortly after a force push to that PR, on GitHub's whim.
