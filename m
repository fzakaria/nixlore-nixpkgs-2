From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openbabel: 2.4 -> 3.1.1
Date: Sun, 10 Jan 2021 19:52:13 +0000
Message-ID: <107845.rc554614318@nixpkgs.nixlore.dev>
In-Reply-To: <107845.patch.a8bb8fcab274@nixpkgs.nixlore.dev>
References: <107845@nixpkgs.nixlore.dev> <107845.patch.a8bb8fcab274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107845#discussion_r554614318
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openbabel/default.nix b/pkgs/development/libraries/openbabel/default.nix
> @@ -1,34 +1,44 @@
> [...]
> -  meta = {
> +  pythonMajorMinor = "${python.sourceVersion.major}.${python.sourceVersion.minor}";
> +
> +  cmakeFlags = [ "-DRUN_SWIG=ON"
> +                 "-DPYTHON_BINDINGS=ON" ];
> +
> +
> +  postFixup =

```suggestion
  cmakeFlags = [
    "-DRUN_SWIG=ON"
    "-DPYTHON_BINDINGS=ON"
  ];

  postFixup =
```
