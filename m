From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bloomrpc: init at 1.5.3
Date: Mon, 07 Feb 2022 00:42:08 +0000
Message-ID: <120292.rc800257982@nixpkgs.nixlore.dev>
In-Reply-To: <120292.patch.587153dba9c3@nixpkgs.nixlore.dev>
References: <120292@nixpkgs.nixlore.dev> <120292.patch.587153dba9c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120292#discussion_r800257982
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bloomrpc/default.nix b/pkgs/development/web/bloomrpc/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    install -m 444 -D ${appimageContents}/${pname}.png \
> +      $out/share/icons/hicolor/512x512/apps/${pname}.png
> +    substituteInPlace $out/share/applications/${pname}.desktop \
> +      --replace 'Exec=AppRun' 'Exec=${pname}'
> +  '';
> +
> +  meta = with lib; {
> +    longDescription = "Inspired by Postman and GraphQL Playground

There should always be description. longDescription is an addition to it. Also longDescription should use multiline strings, not a normal string with newlines.
