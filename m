From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] separateDebugInfo: Use --strip-unneeded
Date: Thu, 17 Feb 2022 07:24:54 +0000
Message-ID: <160259.rc808741166@nixpkgs.nixlore.dev>
In-Reply-To: <160259.patch.4bb779294e0c@nixpkgs.nixlore.dev>
References: <160259@nixpkgs.nixlore.dev> <160259.patch.4bb779294e0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160259#discussion_r808741166
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpsl/default.nix b/pkgs/development/libraries/libpsl/default.nix
> @@ -38,6 +39,7 @@ in stdenv.mkDerivation rec {
>      python3
>      libxslt
>    ] ++ lib.optionals enableValgrindTests [
> +    glibc.debug

(Should this be in valgrind’s `propagatedBuildInputs`, or be left up to its users?)
