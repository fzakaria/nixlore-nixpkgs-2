From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: 27.1.0 -> 27.1.2, update nginx, drop nextcloud25
Date: Mon, 09 Oct 2023 14:03:22 +0000
Message-ID: <259967.rc1350353890@nixpkgs.nixlore.dev>
In-Reply-To: <259967.rc1350246159@nixpkgs.nixlore.dev>
References: <259967@nixpkgs.nixlore.dev> <259967.rc1350246159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259967#discussion_r1350353890
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
> @@ -1,17 +1,14 @@
> [...]
>    generic = {
>      version, hash
>    , eol ? false, extraVulnerabilities ? []
>    , packages
> -  }: let
> -    major = lib.versions.major version;
> -  in stdenv.mkDerivation rec {
> +  }: stdenv.mkDerivation rec {

It is not really important but since we are not using any compilers we might as well not download them or check for makefiles or similar.

Anyway, Ma27 can decide what to do with this. I just thought if we are cleaning up I might bring this up, there is no need to start a discussion here.
