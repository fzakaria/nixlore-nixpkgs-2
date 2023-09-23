From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] top-level: add goPlatform for Go packages
Date: Sat, 23 Sep 2023 23:18:34 +0000
Message-ID: <256761.rc1335078161@nixpkgs.nixlore.dev>
In-Reply-To: <256761.patch.f5ca3ceda325@nixpkgs.nixlore.dev>
References: <256761@nixpkgs.nixlore.dev> <256761.patch.f5ca3ceda325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256761#discussion_r1335078161
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -149,10 +153,16 @@ let
>    package = stdenv.mkDerivation (args // {
>      nativeBuildInputs = [ go ] ++ nativeBuildInputs;
>  
> -    inherit (go) GOOS GOARCH;
> +    env = (args.env or { }) // goPlatform.env.host // {
> +      inherit CGO_ENABLED GO111MODULE GOTOOLCHAIN;
> +      GOFLAGS = lib.concatStringsSep " " (

Why is this being changed to use `concatStringsSep` and `lib.optional`?
