From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mongodb to 4.4/5.0
Date: Mon, 20 Sep 2021 13:00:44 +0000
Message-ID: <137939.rc712143551@nixpkgs.nixlore.dev>
In-Reply-To: <137939.rc712001947@nixpkgs.nixlore.dev>
References: <137939@nixpkgs.nixlore.dev> <137939.rc712001947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137939#discussion_r712143551
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
> @@ -44,7 +68,7 @@ in stdenv.mkDerivation rec {
>      inherit sha256;
>    };
>  
> -  nativeBuildInputs = [ variants.scons ];
> +  nativeBuildInputs = [ variants.scons ] ++ lib.optionals (stdenv.isLinux && versionAtLeast version "4.4") [ lzma ];

Not sure for arm, but for x86_64-darwinthis is not needed.
