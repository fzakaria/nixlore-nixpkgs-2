From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flexget: override jsonschema
Date: Wed, 02 Mar 2022 21:00:41 +0000
Message-ID: <160003.rc818097701@nixpkgs.nixlore.dev>
In-Reply-To: <160003.rc806502135@nixpkgs.nixlore.dev>
References: <160003@nixpkgs.nixlore.dev> <160003.rc806502135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160003#discussion_r818097701
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/flexget/default.nix b/pkgs/applications/networking/flexget/default.nix
> @@ -1,8 +1,34 @@
> [...]
>  
> -python3Packages.buildPythonApplication rec {
> +let
> +  py = python3.override {
> +    packageOverrides = self: super: {
> +
> +      jsonschema = super.jsonschema.overridePythonAttrs (oldAttrs: rec {
> +        version = "3.2.0";

I removed the override.
