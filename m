From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pkgs.protobuf: Fix cpp backend
Date: Mon, 13 Dec 2021 20:46:22 +0000
Message-ID: <147016.rc768108671@nixpkgs.nixlore.dev>
In-Reply-To: <147016.rc764443105@nixpkgs.nixlore.dev>
References: <147016@nixpkgs.nixlore.dev> <147016.rc764443105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147016#discussion_r768108671
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protobuf/default.nix b/pkgs/development/python-modules/protobuf/default.nix
> @@ -42,27 +40,12 @@ buildPythonPackage {
> [...]
> -    cp -v $(find build -name "_message*") $out/${python.sitePackages}/google/protobuf/pyext
> -  '';
> +  pythonImportsCheck = lib.optionals (lib.versionAtLeast protobuf.version "2.6.0") [
> +    "google.protobuf.internal._api_implementation" # Verify that --cpp_implementation worked
> +  ];
>  
>    meta = with lib; {
>      description = "Protocol Buffers are Google's data interchange format";

Done
