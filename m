From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.wavedrom-cli: init at 2.6.9
Date: Tue, 01 Jun 2021 13:35:54 +0000
Message-ID: <123065.rc643109389@nixpkgs.nixlore.dev>
In-Reply-To: <123065.rc639916960@nixpkgs.nixlore.dev>
References: <123065@nixpkgs.nixlore.dev> <123065.rc639916960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123065#discussion_r643109389
X-GitHub-Login: SuperSandro2000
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

This should be moved into node-canvas that other packages using it benefit from it, too.
