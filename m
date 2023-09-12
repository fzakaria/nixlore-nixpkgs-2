From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap.stage0-posix: support x86_64-linux
Date: Tue, 12 Sep 2023 05:44:29 +0000
Message-ID: <232329.rc1322416746@nixpkgs.nixlore.dev>
In-Reply-To: <232329.rc1322364414@nixpkgs.nixlore.dev>
References: <232329@nixpkgs.nixlore.dev> <232329.rc1322364414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232329#discussion_r1322416746
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix
> @@ -3,6 +3,8 @@
>  }:
>  
>  lib.makeScope newScope (self: with self; {
> +  inherit (callPackage ./platforms.nix { }) platforms stage0Arch m2libcArch m2libcOS baseAddress;
> +
>    inherit (self.callPackage ./bootstrap-sources.nix {})
>      version hex0-seed minimal-bootstrap-sources;

Forgot that `bootstrap-sources.nix` is called from `make-bootstrap-sources.nix`. Since `make-bootstrap-sources.nix` is meant to be platform agnostic I've instead removed the `stage0Arch` argument again and moved `hex0-seed` from `bootstrap-sources.nix` to `hex0.nix`.
