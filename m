From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] odoo: use packageOverrides
Date: Sun, 15 May 2022 06:27:18 +0000
Message-ID: <173090.rc873116685@nixpkgs.nixlore.dev>
In-Reply-To: <173090.rc873112772@nixpkgs.nixlore.dev>
References: <173090@nixpkgs.nixlore.dev> <173090.rc873112772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173090#discussion_r873116685
X-GitHub-Login: mkg20001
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

Ah, k. Then I'll merge this.
