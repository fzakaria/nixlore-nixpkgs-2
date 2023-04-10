From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: Fix overriding with overlay-style stdenv
Date: Mon, 10 Apr 2023 04:00:30 +0000
Message-ID: <225051.rc1161414165@nixpkgs.nixlore.dev>
In-Reply-To: <225051.rc1161168683@nixpkgs.nixlore.dev>
References: <225051@nixpkgs.nixlore.dev> <225051.rc1161168683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225051#discussion_r1161414165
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

The intent is to prevent people from misunderstanding it, using it and copying it into other packages. It needs to be kept as a throw.
