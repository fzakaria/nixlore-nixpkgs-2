From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openboardview: macos support
Date: Fri, 03 Feb 2023 21:25:28 +0000
Message-ID: <214420.rc1096297610@nixpkgs.nixlore.dev>
In-Reply-To: <214420.patch.9b9a5b6d5fc6@nixpkgs.nixlore.dev>
References: <214420@nixpkgs.nixlore.dev> <214420.patch.9b9a5b6d5fc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214420#discussion_r1096297610
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/openboardview/default.nix b/pkgs/applications/science/electronics/openboardview/default.nix
> @@ -38,8 +45,13 @@ stdenv.mkDerivation rec {
>  
>    dontWrapGApps = true;
>    postFixup = ''
> -    wrapGApp "$out/bin/${pname}" \
> -      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ gtk3 ]}
> +    if [ -e "$out/openboardview.app" ]; then

To avoid rebuilds on Linux:

```nix
  postFixup = lib.optionalString stdenv.isDarwin ''
    ...
  '' + lib.optionalString (!stdenv.isDarwin) ''
    ...
  '';
```
