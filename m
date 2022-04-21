From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mg,oed,oksh: fix cross-compilation
Date: Thu, 21 Apr 2022 16:59:39 +0000
Message-ID: <169428.rc855401690@nixpkgs.nixlore.dev>
In-Reply-To: <169428.rc855385695@nixpkgs.nixlore.dev>
References: <169428@nixpkgs.nixlore.dev> <169428.rc855385695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169428#discussion_r855401690
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/oksh/default.nix b/pkgs/shells/oksh/default.nix
> @@ -11,6 +13,12 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-076nD0aPps6n5qkR3LQJ6Kn2g3mkov+/M0qSvxNLZ6o=";
>    };
>  
> +  postPatch = lib.optionalString isCross ''
> +    substituteInPlace configure --replace "./conftest" "echo"
> +  '';
> +
> +  configureFlags = [ "--no-strip" ];

Without this flag `make install` will exec `install -s ...`, where `-s` - strip symbol tables. But in case of cross-compilation we have no `strip`, but some target specific strip. Anyway we don't need it, since `fixupPhase` will strip binaries for us.
