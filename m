From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: generate apple packages preparing for update macos sdk
Date: Sun, 17 Jan 2021 15:57:37 +0000
Message-ID: <108590.rc559200700@nixpkgs.nixlore.dev>
In-Reply-To: <108590.patch.9d5cece352e8@nixpkgs.nixlore.dev>
References: <108590@nixpkgs.nixlore.dev> <108590.patch.9d5cece352e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108590#discussion_r559200700
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
> @@ -135,125 +138,135 @@ let
> [...]
> -    inherit version;
> -    name = "${name}-${version}";
> +  fetchAppleOnSDK = sdkName: sha256: pname: let
> +    version = sdkNames.${sdkName}.${pname};
> +  in fetchApple pname version sha256;
> +
> +  appleDerivation_ = pname: version: sdkName: sha256: attrs: stdenv.mkDerivation ({
> +    name = "${pname}-${version}-${sdkName}";

```suggestion
    inherit pname;
    version = "${version}-${sdkName}";
```
Or might as well drop the `sdkName` argument and:
```suggestion
    inherit pname version;
```
