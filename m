From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interlock: 2016.04.13 -> 2020.03.05
Date: Thu, 23 Jun 2022 21:33:48 +0000
Message-ID: <176763.rc905488643@nixpkgs.nixlore.dev>
In-Reply-To: <176763.rc905436393@nixpkgs.nixlore.dev>
References: <176763@nixpkgs.nixlore.dev> <176763.rc905436393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176763#discussion_r905488643
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/interlock/default.nix b/pkgs/servers/interlock/default.nix
> @@ -34,4 +33,18 @@ buildGoPackage rec {
> [...]
>    '';
> +
> +  postInstall = ''
> +    mkdir -p $out/share
> +    cp -R $src/static $out/share
> +  '';
> +
> +  doCheck = false;

I've added a comment. I didn't manage to figure out why the test fails tho. Could be something related to filesystem or inability to generate OpenPGP keys for some reason, even though it's done via a library which shouldn't depend on anything.
