From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitolite: fix reference to /bin
Date: Sun, 28 Aug 2022 05:36:06 +0000
Message-ID: <188554.rc956665322@nixpkgs.nixlore.dev>
In-Reply-To: <188554.patch.c7cbb380bea9@nixpkgs.nixlore.dev>
References: <188554@nixpkgs.nixlore.dev> <188554.patch.c7cbb380bea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188554#discussion_r956665322
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitolite/default.nix b/pkgs/applications/version-management/gitolite/default.nix
> @@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ nettools perl ];
>    nativeBuildInputs = [ makeWrapper ];
> -  propagatedBuildInputs = [ git ];

Why did you add coreutils to propagatedBuildInputs? coreutils is per default available in build environments.
I have to admit, I do understand why git is propagated.
