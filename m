From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.tezos-bls12-381-polynomial: init at 0.1.2
Date: Thu, 20 Oct 2022 06:45:24 +0000
Message-ID: <196583.rc1000203922@nixpkgs.nixlore.dev>
In-Reply-To: <196583.patch.f033d6130336@nixpkgs.nixlore.dev>
References: <196583@nixpkgs.nixlore.dev> <196583.patch.f033d6130336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196583#discussion_r1000203922
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/tezos-bls12-381-polynomial/default.nix b/pkgs/development/ocaml-modules/tezos-bls12-381-polynomial/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitLab {
> +    owner = "nomadic-labs/cryptography";
> +    repo = "privacy-team";
> +    rev = "v${version}";
> +    sha256 = "sha256-HVeKZCPBRJWQXkcI2J7Fl4qGviYLD5x+4W4pAY/W4jA=";
> +  };
> +
> +  propagatedBuildInputs = [bls12-381 data-encoding mec];

```suggestion
  propagatedBuildInputs = [bls12-381 data-encoding];
```

Library `mec` is not needed, is it?
