From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] MPI related packages: use multiple outputs
Date: Sun, 08 Oct 2023 17:10:45 +0000
Message-ID: <259736.rc1349748027@nixpkgs.nixlore.dev>
In-Reply-To: <259736.patch.47c6341abbaa@nixpkgs.nixlore.dev>
References: <259736@nixpkgs.nixlore.dev> <259736.patch.47c6341abbaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259736#discussion_r1349748027
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pmix/default.nix b/pkgs/development/libraries/pmix/default.nix
> @@ -23,15 +23,19 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
>    preConfigure = ''
>      ./autogen.pl
>    '';
>  
> +  postInstall = ''
> +    find $out/lib/ -name "*.la" -exec rm -f \{} \;

Can you say why removing .la files is a good thing in the commit message?
