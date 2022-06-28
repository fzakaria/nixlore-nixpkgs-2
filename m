From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deadbeef 1.8.4 -> 1.9.1
Date: Tue, 28 Jun 2022 14:07:50 +0000
Message-ID: <173484.rc908529416@nixpkgs.nixlore.dev>
In-Reply-To: <173484.patch.b0f641840bfb@nixpkgs.nixlore.dev>
References: <173484@nixpkgs.nixlore.dev> <173484.patch.b0f641840bfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173484#discussion_r908529416
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/deadbeef/default.nix b/pkgs/applications/audio/deadbeef/default.nix
> @@ -36,18 +39,21 @@
>  
>  assert gtk2Support || gtk3Support;
>  
> -stdenv.mkDerivation rec {
> +let
> +  version = "1.9.1";
> +in (overrideCC stdenv clang).mkDerivation {

Why not just `clangStdenv`?
