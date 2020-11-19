From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python: Splice packages to better support cross
Date: Thu, 19 Nov 2020 09:52:35 +0000
Message-ID: <104201.rc526729189@nixpkgs.nixlore.dev>
In-Reply-To: <104201.patch.b57c5d44569e@nixpkgs.nixlore.dev>
References: <104201@nixpkgs.nixlore.dev> <104201.patch.b57c5d44569e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104201#discussion_r526729189
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
> @@ -19,6 +19,10 @@
>  # For the Python package set
>  , packageOverrides ? (self: super: {})
>  , buildPackages
> +, pkgsBuildBuild

In other places of Nixpkgs this will also need to be done eventually. Maybe its better having a single attribute that consists of the 6 `pkgs{theirHost}{theirTarget}` sets? That could be constructed already in `stage.nix`.
