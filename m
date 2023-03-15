From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyperfine: add runtime dependency on bash.out
Date: Wed, 15 Mar 2023 14:23:05 +0000
Message-ID: <197531.rc1137165392@nixpkgs.nixlore.dev>
In-Reply-To: <197531.patch.aa050358f457@nixpkgs.nixlore.dev>
References: <197531@nixpkgs.nixlore.dev> <197531.patch.aa050358f457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197531#discussion_r1137165392
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hyperfine/default.nix b/pkgs/tools/misc/hyperfine/default.nix
> @@ -19,6 +20,8 @@ rustPlatform.buildRustPackage rec {
>  
>    nativeBuildInputs = [ installShellFiles ];
>    buildInputs = lib.optional stdenv.isDarwin Security;
> +  propagatedBuildInputs = [ bash.out # hyperfine uses 'sh -c' which gets symlinked as alias for bash by this derivation
> +                          ];

```suggestion
  propagatedBuildInputs = [
    # hyperfine uses 'sh -c' which gets symlinked as alias for bash by this derivation
    bash.out 
  ];
```
also we probably want to use runtimeShell
