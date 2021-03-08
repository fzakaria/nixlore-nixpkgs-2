From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile: 2.2.7 -> 3.0.5
Date: Mon, 08 Mar 2021 18:09:28 +0000
Message-ID: <115419.rc589638561@nixpkgs.nixlore.dev>
In-Reply-To: <115419.patch.2abcb3c25d1a@nixpkgs.nixlore.dev>
References: <115419@nixpkgs.nixlore.dev> <115419.patch.2abcb3c25d1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115419#discussion_r589638561
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/default.nix b/pkgs/development/interpreters/guile/default.nix
> @@ -1,68 +1,81 @@
> [...]
> -  patches = [
> -    ./eai_system.patch
> -  ] ++ lib.optional (coverageAnalysis != null) ./gcov-file-name.patch
> +then coverageAnalysis
> +else stdenv.mkDerivation)
> +
> +  (rec {
> +    name = "guile-${version}";

```suggestion
    pname = "guile";
```
