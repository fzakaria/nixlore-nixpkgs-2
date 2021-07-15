From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperspace-cli: init at 1.5.1
Date: Thu, 15 Jul 2021 16:50:12 +0000
Message-ID: <130063.rc670645395@nixpkgs.nixlore.dev>
In-Reply-To: <130063.rc669109483@nixpkgs.nixlore.dev>
References: <130063@nixpkgs.nixlore.dev> <130063.rc669109483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130063#discussion_r670645395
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

The reason I didn't use `with` is because of what I've learned here. https://nix.dev/anti-patterns/language#with-attrset-expression
