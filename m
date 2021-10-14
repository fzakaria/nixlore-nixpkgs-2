From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stdenv: add sparc64 cross-compilation support
Date: Thu, 14 Oct 2021 02:18:21 +0000
Message-ID: <141451.rc728579330@nixpkgs.nixlore.dev>
In-Reply-To: <141451.patch.0c5419923c0a@nixpkgs.nixlore.dev>
References: <141451@nixpkgs.nixlore.dev> <141451.patch.0c5419923c0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141451#discussion_r728579330
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
> @@ -19,7 +19,6 @@ in with pkgs; rec {
>    tarMinimal = gnutar.override { acl = null; };
>  
>    busyboxMinimal = busybox.override {
> -    useMusl = !stdenv.targetPlatform.isRiscV;

Might we not need `useMusl` at all anymore if we use `pkgsMusl.busybox` below?
