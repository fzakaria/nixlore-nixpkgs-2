From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apkeep: fix darwin build
Date: Sat, 13 Nov 2021 08:07:28 +0000
Message-ID: <145452.rc748696437@nixpkgs.nixlore.dev>
In-Reply-To: <145452.patch.c04d246eecb2@nixpkgs.nixlore.dev>
References: <145452@nixpkgs.nixlore.dev> <145452.patch.c04d246eecb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145452#discussion_r748696437
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/apkeep/default.nix b/pkgs/tools/misc/apkeep/default.nix
> @@ -12,7 +12,9 @@ rustPlatform.buildRustPackage rec {
>    cargoSha256 = "sha256-YFs2AOMGp0WNrceK14AnigZdJl+UsQdUchpxaI7HSXw=";
>  
>    nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ openssl ];
> +
> +  buildInputs = lib.optionals stdenv.isLinux [ openssl ]

It still needs `openssl` according to the failure: https://github.com/NixOS/nixpkgs/pull/145452/checks?check_run_id=4180402354
```suggestion
  buildInputs = [ openssl ]
```

Tested it locally, and it builds correctly and runs with this change.
