From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] htmldoc: fix darwin build
Date: Thu, 23 Jun 2022 12:49:50 +0000
Message-ID: <178725.rc904982312@nixpkgs.nixlore.dev>
In-Reply-To: <178725.patch.03eab1aeb955@nixpkgs.nixlore.dev>
References: <178725@nixpkgs.nixlore.dev> <178725.patch.03eab1aeb955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178725#discussion_r904982312
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/htmldoc/default.nix b/pkgs/tools/typesetting/htmldoc/default.nix
> @@ -14,8 +14,14 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  # do not generate universal binary on Darwin
> +  # because it is not supported by Nix's clang
> +  preConfigurePhases = "preConfigure";
> +  preConfigure = ''
> +    substituteInPlace configure --replace "-arch x86_64 -arch arm64" ""
> +  '';
> +

```suggestion
  postPatch = ''
    substituteInPlace configure --replace "-arch x86_64 -arch arm64" ""
  '';

```
