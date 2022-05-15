From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] odoo: use packageOverrides
Date: Sun, 15 May 2022 06:15:30 +0000
Message-ID: <173090.rc873115517@nixpkgs.nixlore.dev>
In-Reply-To: <173090.rc873112772@nixpkgs.nixlore.dev>
References: <173090@nixpkgs.nixlore.dev> <173090.rc873112772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173090#discussion_r873115517
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/finance/odoo/default.nix b/pkgs/applications/finance/odoo/default.nix
> @@ -2,19 +2,74 @@
> [...]
> -
>  let
> -  werkzeug = python3Packages.callPackage ../../../development/python-modules/werkzeug/1.nix {};
> -in
> -
> -buildPythonApplication rec {
> +  python = python3.override {
> +    packageOverrides = self: super: {

My advice: ask upstream to move to a more recent Werkzeug.
