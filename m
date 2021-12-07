From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pkgs.protobuf: Fix cpp backend
Date: Tue, 07 Dec 2021 23:40:31 +0000
Message-ID: <147016.rc764443105@nixpkgs.nixlore.dev>
In-Reply-To: <147016.patch.fcbe3f1e37dd@nixpkgs.nixlore.dev>
References: <147016@nixpkgs.nixlore.dev> <147016.patch.fcbe3f1e37dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147016#discussion_r764443105
X-GitHub-Login: SuperSandro2000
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

The package has no maintainer. Do you want to add yourself?
