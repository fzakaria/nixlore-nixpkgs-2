From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperspace-cli: init at 1.5.1
Date: Thu, 15 Jul 2021 16:55:46 +0000
Message-ID: <130063.rc670649350@nixpkgs.nixlore.dev>
In-Reply-To: <130063.rc669109483@nixpkgs.nixlore.dev>
References: <130063@nixpkgs.nixlore.dev> <130063.rc669109483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130063#discussion_r670649350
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

@SuperSandro2000 
> Static analysis can’t reason about the code, because it would have to actually evaluate this file to see what variables are in scope.

This is the only reason I have not to use `with` here, is this somehow not a valid criticism of `with` in this context? If everything in nixpkgs stopped using `with` in this way that you're proposing, wouldn't it be better on a technical level?
