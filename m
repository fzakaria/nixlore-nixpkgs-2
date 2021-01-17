From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: generate apple packages preparing for update macos sdk
Date: Sun, 17 Jan 2021 18:04:10 +0000
Message-ID: <108590.rc559216655@nixpkgs.nixlore.dev>
In-Reply-To: <108590.rc559200700@nixpkgs.nixlore.dev>
References: <108590@nixpkgs.nixlore.dev> <108590.rc559200700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108590#discussion_r559216655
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

It's just that it seems like a "bootstrap_cmds-121-foo-123" by default is not going to differ in contents from, say, "bootstrap_cmds-121-bar-321" except for the name
