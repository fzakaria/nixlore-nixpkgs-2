From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: 27.1.0 -> 27.1.2, update nginx, drop nextcloud25
Date: Mon, 09 Oct 2023 13:46:46 +0000
Message-ID: <259967.rc1350333402@nixpkgs.nixlore.dev>
In-Reply-To: <259967.rc1350246159@nixpkgs.nixlore.dev>
References: <259967@nixpkgs.nixlore.dev> <259967.rc1350246159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259967#discussion_r1350333402
X-GitHub-Login: RaitoBezarius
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

Thank you, I know what is `stdenvNoCC`, but that does not help me to understand the benefits, if a compiler changes, the whole tree will change anyway.
