From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uefitoolPackages.new-engine: A62 -> A71
Date: Fri, 02 May 2025 16:09:48 +0000
Message-ID: <240420.rc2071840811@nixpkgs.nixlore.dev>
In-Reply-To: <240420.patch.c570df851d69@nixpkgs.nixlore.dev>
References: <240420@nixpkgs.nixlore.dev> <240420.patch.c570df851d69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240420#discussion_r2071840811
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/uefitool/new-engine.nix b/pkgs/tools/system/uefitool/new-engine.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "uefitool";
> +  version = "A71";
> +
> +  src = fetchFromGitHub {
> +    sha256 = "sha256-NRlrKm5+eED6oyvFRSEhn0EUbMsPJtuFAyv3vgY/IUI=";
> +    owner = "LongSoft";
> +    repo = pname;
> +    rev = version;

```suggestion
    repo = "uefitool";
    tag = version;
```
the repo shouldn't change when overriding the `pname` and a few months ago the `tag` attr was added to the gh fetcher (see #355973 ).
