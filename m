From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.wavedrom-cli: init at 2.6.9
Date: Wed, 02 Jun 2021 15:12:25 +0000
Message-ID: <123065.rc644062996@nixpkgs.nixlore.dev>
In-Reply-To: <123065.rc639916960@nixpkgs.nixlore.dev>
References: <123065@nixpkgs.nixlore.dev> <123065.rc639916960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123065#discussion_r644062996
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -326,5 +326,14 @@ let
>          --prefix NODE_PATH : ${self.prettier}/lib/node_modules
>        '';
>      };
> +
> +    wavedrom-cli = super.wavedrom-cli.override {
> +      nativeBuildInputs = [ pkgs.pkg-config self.node-pre-gyp ];
> +      buildInputs = with pkgs; [

@SuperSandro2000 IIRC there's no easy way to fix intermediate dependencies with node2nix, so the easiest way to fix them would be in the leaf packages. I might be mistaken though.
