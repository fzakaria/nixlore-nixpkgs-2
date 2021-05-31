From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lowdown: fix aarch64-darwin by removing deprecated sandbox
Date: Mon, 31 May 2021 02:13:32 +0000
Message-ID: <125004.rc642171078@nixpkgs.nixlore.dev>
In-Reply-To: <125004.patch.47c2be0ad02b@nixpkgs.nixlore.dev>
References: <125004@nixpkgs.nixlore.dev> <125004.patch.47c2be0ad02b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125004#discussion_r642171078
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/lowdown/default.nix b/pkgs/tools/typesetting/lowdown/default.nix
> @@ -14,6 +14,9 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ which ]
>      ++ lib.optionals stdenv.isDarwin [ fixDarwinDylibNames ];
>  
> +  preConfigure = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64)

Please use this style:
```suggestion
  preConfigure = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''
    echo 'HAVE_SANDBOX_INIT=0' > configure.local
  ''
```
There is a subtle edge case with overrides where adding `""` strings together (imagine adding extra `preConfigure` steps in an override) will result a missing newline and broken bash code.
