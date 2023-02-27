From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry2nix: fix override bootstrapped-pip
Date: Mon, 27 Feb 2023 07:14:41 +0000
Message-ID: <218399.rc1118357699@nixpkgs.nixlore.dev>
In-Reply-To: <218399.rc1118303335@nixpkgs.nixlore.dev>
References: <218399@nixpkgs.nixlore.dev> <218399.rc1118303335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218399#discussion_r1118357699
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix
> @@ -2410,7 +2410,7 @@ lib.composeManyExtensions [
>  
>        # Stop infinite recursion by using bootstrapped pkg from nixpkgs
>        bootstrapped-pip = super.bootstrapped-pip.override {
> -        wheel = (pkgs.python3.pkgs.override {
> +        wheel = (pkgs.python.pkgs.override {
>            python = self.python;
>          }).wheel;

Fixed.
