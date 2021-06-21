From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mautrix-telegram: 0.9.0 -> 0.10.0
Date: Mon, 21 Jun 2021 22:13:01 +0000
Message-ID: <126872.rc655737882@nixpkgs.nixlore.dev>
In-Reply-To: <126872.patch.0226616e21c1@nixpkgs.nixlore.dev>
References: <126872@nixpkgs.nixlore.dev> <126872.patch.0226616e21c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126872#discussion_r655737882
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mautrix-signal/default.nix b/pkgs/servers/mautrix-signal/default.nix
> @@ -1,6 +1,18 @@
> [...]
> +{ lib, python3, fetchFromGitHub }:
>  
> -python3Packages.buildPythonPackage rec {
> +let
> +  python = python3.override {
> +    packageOverrides = self: super: {
> +      mautrix = super.mautrix.overridePythonAttrs (oldAttrs: rec {
> +        version = "0.8.18";

Same here: Please override name as well
