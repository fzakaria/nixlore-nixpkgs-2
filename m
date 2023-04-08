From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: Fix overriding with overlay-style stdenv
Date: Sat, 08 Apr 2023 23:16:50 +0000
Message-ID: <225051.rc1161168683@nixpkgs.nixlore.dev>
In-Reply-To: <225051.patch.eed069a5bc40@nixpkgs.nixlore.dev>
References: <225051@nixpkgs.nixlore.dev> <225051.patch.eed069a5bc40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225051#discussion_r1161168683
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -1,182 +1,243 @@
> [...]
> -, buildFlags ? ""
> -, buildFlagsArray ? ""
> -
> -, ... }@args':
> -
> -with builtins;
> -
> -assert goPackagePath != "" -> throw "`goPackagePath` is not needed with `buildGoModule`";

This shouldn't be removed.
