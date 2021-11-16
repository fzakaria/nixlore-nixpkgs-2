From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] capnproto: fix cross; fix static
Date: Tue, 16 Nov 2021 18:28:57 +0000
Message-ID: <138708.rc750552083@nixpkgs.nixlore.dev>
In-Reply-To: <138708.patch.9863fadf62e2@nixpkgs.nixlore.dev>
References: <138708@nixpkgs.nixlore.dev> <138708.patch.9863fadf62e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138708#discussion_r750552083
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/capnproto/default.nix b/pkgs/development/libraries/capnproto/default.nix
> @@ -9,6 +9,11 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-soBUp6K/6kK/w5LI0AljDZTXLozoaiOtbxi15yV0Bk8=";
>    };
>  
> +  nativeBuildInputs = [ cmake ]
> +    ++ lib.optional (!(stdenv.hostPlatform.isCompatible stdenv.buildPlatform)) capnproto;

```suggestion
    ++ lib.optional (!stdenv.hostPlatform.isCompatible stdenv.buildPlatform) capnproto;
```

Are those equivalent?
