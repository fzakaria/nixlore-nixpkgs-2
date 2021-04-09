From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pista: init at v0.1.5
Date: Fri, 09 Apr 2021 20:47:31 +0000
Message-ID: <118914.rc610896689@nixpkgs.nixlore.dev>
In-Reply-To: <118914.patch.b6461c156506@nixpkgs.nixlore.dev>
References: <118914@nixpkgs.nixlore.dev> <118914.patch.b6461c156506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118914#discussion_r610896689
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pista/default.nix b/pkgs/tools/misc/pista/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Simple {bash, zsh} prompt for programmers";
> +    homepage = "https://github.com/NerdyPepper/pista";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ nerdypepper ];
> +  };
> +}

```suggestion
{ stdenv, lib, rustPlatform, fetchFromGitHub, openssl, pkg-config }:

rustPlatform.buildRustPackage rec {
  pname = "pista";
  version = "0.1.5";

  src = fetchFromGitHub {
    owner = "NerdyPepper";
    repo = "pista";
    rev = "v${version}";
    sha256 = "1nrqgl5r5ja95g5xhfvkvfz72g318pqc7yj4fwl6xnad19smvms0";
  };

  cargoSha256 = "1qjg4z4nfqmiawczs4p4rf4mq250aqb5brd3hd2jcjdhqajksr90";

  nativeBuildInputs = [ pkg-config ];
  buildInputs = [ openssl ];

  # has not tests
  doCheck = false;

  meta = with lib; {
    description = "Simple {bash, zsh} prompt for programmers";
    homepage = "https://github.com/NerdyPepper/pista";
    license = licenses.mit;
    maintainers = with maintainers; [ nerdypepper ];
  };
}
```
