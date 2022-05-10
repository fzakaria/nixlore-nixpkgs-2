From: "Prillan" <Prillan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydyf: fix failing tests
Date: Tue, 10 May 2022 10:57:06 +0000
Message-ID: <172295.rc869100187@nixpkgs.nixlore.dev>
In-Reply-To: <172295.rc869072051@nixpkgs.nixlore.dev>
References: <172295@nixpkgs.nixlore.dev> <172295.rc869072051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172295#discussion_r869100187
X-GitHub-Login: Prillan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydyf/default.nix b/pkgs/development/python-modules/pydyf/default.nix
> @@ -19,6 +20,15 @@ buildPythonPackage rec {
> [...]
>    };
>  
> +  patches = [
> +    # Fix tests for Ghostscript 9.56
> +    # Remove after v0.1.3 has been released
> +    (fetchpatch {
> +      url = "https://github.com/CourtBouillon/pydyf/commit/d4c34823f1d15368753c9c26f7acc7a24fc2d979.patch";
> +      sha256 = "sha256-Fx5I/8nRG6ULWiTV12WLeiJp9XPLm2E2QiNLy86MJB4=";

That's really odd, I must have done something wrong when I tested it locally.. Anyway, I could reproduce it and have now updated the hash.

Thanks!
