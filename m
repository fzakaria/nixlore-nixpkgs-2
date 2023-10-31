From: "athre0z" <athre0z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libclang: init at 16.0.6
Date: Tue, 31 Oct 2023 20:52:54 +0000
Message-ID: <255974.rc1378153546@nixpkgs.nixlore.dev>
In-Reply-To: <255974.patch.a756d983d42d@nixpkgs.nixlore.dev>
References: <255974@nixpkgs.nixlore.dev> <255974.patch.a756d983d42d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255974#discussion_r1378153546
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libclang-pip/default.nix b/pkgs/development/python-modules/libclang-pip/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  platform = let
> +    os = if stdenvNoCC.isDarwin then "darwin" else "linux";
> +    arch = if stdenvNoCC.isAarch64 then "aarch64" else "x86_64";
> +  in "${arch}-${os}";
> +
> +in buildPythonPackage rec {
> +  # libclang is reserved by clang package
> +  pname = "libclan-pip";

```suggestion
  pname = "libclang-pip";
```
