From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: drop wayland dependency on Darwin
Date: Sun, 06 Dec 2020 15:07:49 +0000
Message-ID: <106070.rc537056858@nixpkgs.nixlore.dev>
In-Reply-To: <106070.patch.c377ced8de37@nixpkgs.nixlore.dev>
References: <106070@nixpkgs.nixlore.dev> <106070.patch.c377ced8de37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106070#discussion_r537056858
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -98,6 +98,7 @@ stdenv.mkDerivation rec {
>      python3
>      ruby
>      glib # for gdbus-codegen
> +  ] ++ optionals stdenv.isLinux [

Could you please use qualified `stdenv.lib.optionals`? We really should get rid of the `with` statement.

Otherwise looks good to me if it builds on Darwin.
