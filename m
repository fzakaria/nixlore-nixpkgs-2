From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bat: 0.15.4 -> 0.16.0
Date: Sat, 03 Oct 2020 22:56:31 +0000
Message-ID: <99429.rc499188444@nixpkgs.nixlore.dev>
In-Reply-To: <99429.patch.02594b3aed2d@nixpkgs.nixlore.dev>
References: <99429@nixpkgs.nixlore.dev> <99429.patch.02594b3aed2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99429#discussion_r499188444
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bat/default.nix b/pkgs/tools/misc/bat/default.nix
> @@ -1,27 +1,34 @@
> [...]
>  
> -  cargoSha256 = "0myz06hjv4hwzmyqa9l36i9j9d213a0mnq8rvx6wyff7mr9zk99i";
> +  cargoSha256 = "19vhhxfyx3nrngcs6dvwldnk9h4lvs7xjkb31aj1y0pyawz882h9";
>  
> -  nativeBuildInputs = [ pkgconfig installShellFiles makeWrapper ];
> +  nativeBuildInputs = [ pkg-config installShellFiles makeWrapper ];
>  
>    buildInputs = stdenv.lib.optionals stdenv.isDarwin [ Security libiconv ];

you can fix the darwin build with:
```
  # Remove after https://github.com/NixOS/nixpkgs/pull/97000 lands into master
  preConfigure = stdenv.lib.optionalString stdenv.isDarwin ''
    unset SDKROOT
  '';
```
