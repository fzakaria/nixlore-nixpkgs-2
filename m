From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Enable cross-compilation between both Darwin platforms
Date: Thu, 28 Sep 2023 20:45:41 +0000
Message-ID: <256590.rc1340649694@nixpkgs.nixlore.dev>
In-Reply-To: <256590.rc1340396620@nixpkgs.nixlore.dev>
References: <256590@nixpkgs.nixlore.dev> <256590.rc1340396620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256590#discussion_r1340649694
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/libSystem.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/libSystem.nix
> @@ -1,4 +1,4 @@
> -{ stdenvNoCC, buildPackages, MacOSX-SDK }:
> +{ stdenvNoCC, buildPackages, MacOSX-SDK, withLibresolv ? null }:

It simplifies the definition of the bootstrap stdenv. It needs to override Libsystem not to include Csu and libresolv. It’s easier and cleaner if I can do that unconditionally (especially since Libsystem is versioned inconsistently depending on whether it comes from the SDK or is built from a source release).
