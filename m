From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: Fix overriding with overlay-style stdenv
Date: Mon, 10 Apr 2023 03:27:33 +0000
Message-ID: <225051.rc1161405594@nixpkgs.nixlore.dev>
In-Reply-To: <225051.rc1161168683@nixpkgs.nixlore.dev>
References: <225051@nixpkgs.nixlore.dev> <225051.rc1161168683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225051#discussion_r1161405594
X-GitHub-Login: ShamrockLee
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

It's reasonable to `warn`, but it seems overkill to `throw` on something that wouldn't even affect the build.
