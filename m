From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.warble: init at 1.2.9
Date: Mon, 19 Jun 2023 20:33:36 +0000
Message-ID: <238628.rc1234459249@nixpkgs.nixlore.dev>
In-Reply-To: <238628.rc1234439959@nixpkgs.nixlore.dev>
References: <238628@nixpkgs.nixlore.dev> <238628.rc1234439959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238628#discussion_r1234459249
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/warble/default.nix b/pkgs/development/python-modules/warble/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-oezcRD1AddWmDYDxueE0EwK0+UN/EZ5GQxwkdCz4xoY=";
> +  };
> +
> +  nativeBuildInputs = [
> +    gcc49

Thanks for the review, I just tested it with `gcc` and `gcc13`, both of them compiles just fine.

The reason why I put `gcc49` in the first place was because https://github.com/NixOS/nixpkgs/pull/238630 (a package depends on `warble`) does not compile with `gcc` and `gcc13` (error with `nlohmann_json`), and I just copy-pasta-ed everything from there.
