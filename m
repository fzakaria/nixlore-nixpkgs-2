From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.rdkit: init at 2020.09.3
Date: Mon, 21 Dec 2020 19:30:45 +0000
Message-ID: <107268.rc546889787@nixpkgs.nixlore.dev>
In-Reply-To: <107268.patch.947ccc54ae22@nixpkgs.nixlore.dev>
References: <107268@nixpkgs.nixlore.dev> <107268.patch.947ccc54ae22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107268#discussion_r546889787
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/maeparser/default.nix b/pkgs/development/libraries/maeparser/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "maestro file parser";
> +    maintainers = [ maintainers.rmcgibbo ];
> +    platforms = with platforms; linux ++ darwin;
> +    license = licenses.mit;
> +  };
> +
> +}

```suggestion
}:

stdenv.mkDerivation rec {
  pname = "maeparser";
  version = "1.2.4";

  src = fetchFromGitHub {
    owner = "schrodinger";
    repo = "maeparser";
    rev = "v${version}";
    sha256 = "1qzp8d58ksy88y4fx1b0x65wycslm7zxzbb8ns28gkjh12xpzhwz";
  };
  
  nativeBuildInputs = [ cmake ];
  buildInputs = [ boost zlib ];

  meta = with stdenv.lib; {
    description = "maestro file parser";
    maintainers = [ maintainers.rmcgibbo ];
    platforms = with platforms; linux ++ darwin;
    license = licenses.mit;
  };
}
```
