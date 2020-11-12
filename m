From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kresd service: switch .listenDoH to new implementation
Date: Thu, 12 Nov 2020 21:18:57 +0000
Message-ID: <103633.rc522432407@nixpkgs.nixlore.dev>
In-Reply-To: <103633.rc522385391@nixpkgs.nixlore.dev>
References: <103633@nixpkgs.nixlore.dev> <103633.rc522385391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103633#discussion_r522432407
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/knot-resolver/default.nix b/pkgs/servers/dns/knot-resolver/default.nix
> @@ -38,6 +39,11 @@ unwrapped = stdenv.mkDerivation rec {
>      # ExecStart can't be overwritten in overrides.
>      # We need that to use wrapped executable and correct config file.
>      sed '/^ExecStart=/d' -i systemd/kresd@.service.in
> +  ''
> +    # some tests have issues with network sandboxing, apparently
> +  + optionalString doInstallCheck ''
> +    sed '1i os.exit(77)' -i daemon/lua/trust_anchors.test/bootstrap.test.lua

Well, why not 🤷🏽   Similar enough, same end result.  It doesn't seem important to me at all.
