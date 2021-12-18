From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspellDicts: fix cross compilation
Date: Sat, 18 Dec 2021 16:02:25 +0000
Message-ID: <150933.rc771839552@nixpkgs.nixlore.dev>
In-Reply-To: <150933.patch.770e26126f98@nixpkgs.nixlore.dev>
References: <150933@nixpkgs.nixlore.dev> <150933.patch.770e26126f98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150933#discussion_r771839552
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aspell/dictionaries.nix b/pkgs/development/libraries/aspell/dictionaries.nix
> @@ -41,10 +41,12 @@ let
>      stdenv.mkDerivation ({
>        name = "aspell-dict-${shortName}";
>  
> -      buildInputs = [aspell which];
> +      nativeBuildInputs = [ aspell which ];

when doing this kind of changes, adding `strictDeps = true;` helps avoid unintentional regression
