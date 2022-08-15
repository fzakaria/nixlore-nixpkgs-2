From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabref: add GSettings schemas path
Date: Mon, 15 Aug 2022 07:49:28 +0000
Message-ID: <185019.rc945496527@nixpkgs.nixlore.dev>
In-Reply-To: <185019.rc945460352@nixpkgs.nixlore.dev>
References: <185019@nixpkgs.nixlore.dev> <185019.rc945460352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185019#discussion_r945496527
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/jabref/default.nix b/pkgs/applications/office/jabref/default.nix
> @@ -121,6 +124,7 @@ stdenv.mkDerivation rec {
>      wrapProgram $out/bin/JabRef \
>        --prefix PATH : ${lib.makeBinPath [ xdg-utils ]} \
>        --set JAVA_HOME "${jdk}" \
> +      --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH" \

It's set by glib hook.

https://github.com/NixOS/nixpkgs/blob/eb642f80f9aecc19312909e08601a3c2020b5ce2/pkgs/development/libraries/glib/setup-hook.sh#L24
