From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: generate apple packages preparing for update macos sdk
Date: Sun, 17 Jan 2021 17:38:56 +0000
Message-ID: <108590.rc559213670@nixpkgs.nixlore.dev>
In-Reply-To: <108590.rc559200700@nixpkgs.nixlore.dev>
References: <108590@nixpkgs.nixlore.dev> <108590.rc559200700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108590#discussion_r559213670
X-GitHub-Login: holymonson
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

I prefer using the full name `${pname}-${version}-${sdkPname}-${sdkVersion}` like `xnu-7195.50.7.100.1-macos-11.0.1`, because it's clear and some packages may be in multiple SDKs, say `bootstrap_cmds-121-macos-11.0.1` and `bootstrap_cmds-116-developer-tools-11.3.1`, we can distinguish by name easily.
