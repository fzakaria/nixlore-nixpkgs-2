From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msbuild: always use shared library from dotnet-sdk
Date: Wed, 24 May 2023 11:53:38 +0000
Message-ID: <233675.rc1203977747@nixpkgs.nixlore.dev>
In-Reply-To: <233675.patch.a3ec8a5128b5@nixpkgs.nixlore.dev>
References: <233675@nixpkgs.nixlore.dev> <233675.patch.a3ec8a5128b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233675#discussion_r1203977747
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/roslyn/default.nix b/pkgs/development/compilers/roslyn/default.nix

It seems like the darwin build fails, since it cant find osx runtime packages for dotnet 3.0: https://logs.ofborg.org/?key=nixos/nixpkgs.233675&attempt_id=8c955f0d-bdd2-4b7a-bf8d-22c9867fe9d6

This is because of incomplete `deps.nix`. Try regenerating the `deps.nix` file by running `$(nix-build -A roslyn.fetch-deps)`
