From: "piperswe" <piperswe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stdenv: add sparc64 cross-compilation support
Date: Thu, 14 Oct 2021 04:13:09 +0000
Message-ID: <141451.rc728621003@nixpkgs.nixlore.dev>
In-Reply-To: <141451.rc728579330@nixpkgs.nixlore.dev>
References: <141451@nixpkgs.nixlore.dev> <141451.rc728579330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141451#discussion_r728621003
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
> @@ -19,7 +19,6 @@ in with pkgs; rec {
>    tarMinimal = gnutar.override { acl = null; };
>  
>    busyboxMinimal = busybox.override {
> -    useMusl = !stdenv.targetPlatform.isRiscV;

Removing this line was an oversight, pkgsMusl would fail on sparc64 since musl isn't available on sparc64. I've re-added this line with `isSparc` instead of `isRiscV` (since musl supports RISC-V now)
