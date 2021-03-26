From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tex-match: init at 1.2.0
Date: Fri, 26 Mar 2021 13:15:26 +0000
Message-ID: <117545.rc602281667@nixpkgs.nixlore.dev>
In-Reply-To: <117545.patch.9063f676b790@nixpkgs.nixlore.dev>
References: <117545@nixpkgs.nixlore.dev> <117545.patch.9063f676b790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117545#discussion_r602281667
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/tex-match/default.nix b/pkgs/tools/typesetting/tex/tex-match/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  pname = "tex-match";
> +  version = "1.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "zoeyfyi";
> +    repo = "TeX-Match";
> +    rev = "65498b4013f493852276f3f918eeed35479f72d3";

This doesn't match the version attribute you specified above. Please either change this to

```suggestion
    rev = "v${version}";
```

or change the version attribute to "unstable-" + the date of this commit:
```nix
  version = "unstable-2021-01-12";
```
