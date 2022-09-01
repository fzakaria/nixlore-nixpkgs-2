From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmctl: fix version encoded inside binary
Date: Thu, 01 Sep 2022 22:56:34 +0000
Message-ID: <184978.rc961163044@nixpkgs.nixlore.dev>
In-Reply-To: <184978.rc936609685@nixpkgs.nixlore.dev>
References: <184978@nixpkgs.nixlore.dev> <184978.rc936609685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184978#discussion_r961163044
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/cmctl/default.nix b/pkgs/applications/networking/cluster/cmctl/default.nix
> @@ -1,14 +1,19 @@
> [...]
> +let
>    version = "1.9.1";
> +  rev = "4486c01f726f17d2790a8a563ae6bc6e98465505";
> +
> +in buildGoModule rec {
> +  pname = "cmctl";
> +  inherit version;
> +  inherit rev;

My preference:

```suggestion
buildGoModule rec {
  pname = "cmctl";
  version = "1.9.1";

  src = fetchFromGitHub {
    owner = "cert-manager";
    repo = "cert-manager";
    rev = "4486c01f726f17d2790a8a563ae6bc6e98465505";
    sha256 = "1rzm6dn88nc2c8kayg1y9r7gkmbx42s0ph93ji7z56gqqpbqjmk7";
  };
```

Update script will still work this way.
