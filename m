From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdds: Get source archives from gitlab
Date: Tue, 06 Dec 2022 12:02:17 +0000
Message-ID: <204729.rc1040885280@nixpkgs.nixlore.dev>
In-Reply-To: <204729.patch.39c3060564f0@nixpkgs.nixlore.dev>
References: <204729@nixpkgs.nixlore.dev> <204729.patch.39c3060564f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204729#discussion_r1040885280
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mdds/default.nix b/pkgs/development/libraries/mdds/default.nix
> @@ -15,6 +17,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    buildInputs = lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ];
> +  nativeBuildInputs = [ autoreconfHook ];

```suggestion
  nativeBuildInputs = [ autoreconfHook ];

  buildInputs = lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ];

  postInstall = ''
    mkdir -p "$out/lib/pkgconfig"
    cp "$out/share/pkgconfig/"* "$out/lib/pkgconfig"
  '';
```

lets fix the ordering while we are at it
