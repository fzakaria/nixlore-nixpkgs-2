From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: enable gssapi/kerberos support
Date: Fri, 30 Apr 2021 13:42:20 +0000
Message-ID: <121071.rc623887035@nixpkgs.nixlore.dev>
In-Reply-To: <121071.rc623504897@nixpkgs.nixlore.dev>
References: <121071@nixpkgs.nixlore.dev> <121071.rc623504897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121071#discussion_r623887035
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -8,6 +8,8 @@ let
>  
>        # This is important to obtain a version of `libpq` that does not depend on systemd.
>        , enableSystemd ? (lib.versionAtLeast version "9.6" && !stdenv.isDarwin)
> +      , gssSupport ? with stdenv.hostPlatform; !isWindows && !isStatic, libkrb5 ? null

Rebased on staging, and applied this change.

As a side note, I did copy that method from curl directly:  https://github.com/NixOS/nixpkgs/blob/dc68eb58bb8d4dc3cfb8896932e6146c45579932/pkgs/tools/networking/curl/default.nix#L11
