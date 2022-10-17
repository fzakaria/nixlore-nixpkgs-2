From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faiss: fix darwin build
Date: Mon, 17 Oct 2022 12:45:53 +0000
Message-ID: <196396.rc997015366@nixpkgs.nixlore.dev>
In-Reply-To: <196396.rc996946354@nixpkgs.nixlore.dev>
References: <196396@nixpkgs.nixlore.dev> <196396.rc996946354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196396#discussion_r997015366
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/faiss/default.nix b/pkgs/development/libraries/science/math/faiss/default.nix
> @@ -47,6 +48,8 @@ stdenv.mkDerivation {
>      pythonPackages.setuptools
>      pythonPackages.pip
>      pythonPackages.wheel
> +  ] ++ lib.optionals stdenv.cc.isClang [

Not that I know... also, now we're in 22.11 freeze, so any stdenv changes will likely have to wait a few weeks.
