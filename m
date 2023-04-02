From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/apache-httpd: formating the config file
Date: Sun, 02 Apr 2023 10:16:07 +0000
Message-ID: <215558.rc1155281614@nixpkgs.nixlore.dev>
In-Reply-To: <215558.rc1155280119@nixpkgs.nixlore.dev>
References: <215558@nixpkgs.nixlore.dev> <215558.rc1155280119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215558#discussion_r1155281614
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/default.nix b/pkgs/build-support/writers/default.nix
> @@ -219,6 +219,21 @@ let
> [...]
> +    {id="";for(i=idx;i<ctx;i++)id=sprintf("%s%s", id, "\t");printf "%s%s\n", id, $0}
> +  '';
> +
> +  writeHttpdConfig = name: text: pkgs.runCommand name {
> +    inherit text;
> +    passAsFile = [ "text" ];
> +  } /* sh */ ''
> +    ${pkgs.gawk}/bin/awk -f ${awkFormatHttpd} "$textPath" | ${pkgs.gnused}/bin/sed '/^\s*$/d' > $out

In case I haven't forgotten, sed removes empty lines.
