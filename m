From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: fix cross compilation
Date: Sun, 23 Jan 2022 12:54:16 +0000
Message-ID: <156303.rc790272565@nixpkgs.nixlore.dev>
In-Reply-To: <156303.patch.fae7115d2ed3@nixpkgs.nixlore.dev>
References: <156303@nixpkgs.nixlore.dev> <156303.patch.fae7115d2ed3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156303#discussion_r790272565
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
> @@ -208,6 +208,10 @@ in stdenv.mkDerivation (common // {
>      "-DPLUGIN_AUTH_PAM=OFF"
>      "-DWITHOUT_OQGRAPH=1"
>      "-DWITHOUT_PLUGIN_S3=1"
> +  ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
> +    # TODO: revisit this if nixpkgs supports any architecture whose stack grows upwards

I don't think this should be a `TODO`, because it's not likely to be actionable to somebody reading this.
