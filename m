From: "musfay" <musfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multimc: hardcode jdk paths and use latest jdk by default
Date: Sat, 19 Jun 2021 15:56:29 +0000
Message-ID: <127456.rc654811659@nixpkgs.nixlore.dev>
In-Reply-To: <127456.rc654811055@nixpkgs.nixlore.dev>
References: <127456@nixpkgs.nixlore.dev> <127456.rc654811055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127456#discussion_r654811659
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/multimc/default.nix b/pkgs/games/multimc/default.nix
> @@ -14,7 +13,13 @@ in mkDerivation rec {
>      fetchSubmodules = true;
>    };
>    nativeBuildInputs = [ cmake file makeWrapper ];
> -  buildInputs = [ qtbase jdk zlib ];
> +  buildInputs = [ qtbase jdk8 zlib ];
> +
> +  postPatch = ''

If we add two `java` binaries to PATH, multimc(not only) will pick the first one. We should provide both versions of `java` as lots of people plays on older versions.
