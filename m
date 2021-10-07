From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjaylink: Init at 0.2.0
Date: Thu, 07 Oct 2021 22:00:21 +0000
Message-ID: <140901.rc724563290@nixpkgs.nixlore.dev>
In-Reply-To: <140901.patch.d66a5122227d@nixpkgs.nixlore.dev>
References: <140901@nixpkgs.nixlore.dev> <140901.patch.d66a5122227d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140901#discussion_r724563290
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libjaylink/default.nix b/pkgs/development/libraries/libjaylink/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchgit {
> +    url = "https://gitlab.zapb.de/libjaylink/libjaylink.git";
> +    rev = "${version}";
> +    sha256 = "0ndyfh51hiqyv2yscpj6qd091w7myxxjid3a6rx8f6k233vy826q";
> +  };
> +in stdenv.mkDerivation rec {
> +  pname = "libjaylink";
> +  inherit src version;

```suggestion
stdenv.mkDerivation rec {
  pname = "libjaylink";
  version = "0.2.0";

  src = fetchgit {
    url = "https://gitlab.zapb.de/libjaylink/libjaylink.git";
    rev = version;
    sha256 = "0ndyfh51hiqyv2yscpj6qd091w7myxxjid3a6rx8f6k233vy826q";
  };
```
