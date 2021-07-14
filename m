From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperspace-cli: init at 1.5.1
Date: Wed, 14 Jul 2021 16:50:55 +0000
Message-ID: <130063.rc669788340@nixpkgs.nixlore.dev>
In-Reply-To: <130063.rc669109483@nixpkgs.nixlore.dev>
References: <130063@nixpkgs.nixlore.dev> <130063.rc669109483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130063#discussion_r669788340
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -35,6 +35,25 @@ let
> [...]
>  
> +    hyperspace-cli = super."@hyperspace/cli".override {
> +      nativeBuildInputs = [
> +          pkgs.makeWrapper
> +          pkgs.libtool
> +          pkgs.autoconf
> +          pkgs.automake
> +      ];

Is it not arguable that avoiding the use of `with` here is beneficial as it won't have to be evaluated, or something like that?
