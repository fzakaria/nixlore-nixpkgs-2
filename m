From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Eval fixes for cross-compilation
Date: Sat, 13 Aug 2022 21:15:30 +0000
Message-ID: <181497.rc945190331@nixpkgs.nixlore.dev>
In-Reply-To: <181497.patch.058764026b07@nixpkgs.nixlore.dev>
References: <181497@nixpkgs.nixlore.dev> <181497.patch.058764026b07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181497#discussion_r945190331
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/conda/default.nix b/pkgs/tools/package-management/conda/default.nix
> @@ -42,7 +42,7 @@ let
>          zlib # libz.so.1
>        ];
>      in
> -      runCommand "conda-install" { buildInputs = [ makeWrapper zlib]; }
> +      runCommand "conda-install" { buildInputs = [ buildPackages.makeWrapper zlib]; }

`nativeBuildInputs` works in `runCommand`
