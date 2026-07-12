From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fdroidserver: use ruamel.yaml 0.17.21
Date: Sun, 12 Jul 2026 17:22:35 +0000
Message-ID: <254518.rc3566761347@nixpkgs.nixlore.dev>
In-Reply-To: <254518.patch.a4a5d65150c2@nixpkgs.nixlore.dev>
References: <254518@nixpkgs.nixlore.dev> <254518.patch.a4a5d65150c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254518#discussion_r3566761347
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fdroidserver/default.nix b/pkgs/development/tools/fdroidserver/default.nix
> @@ -58,7 +78,13 @@ python.pkgs.buildPythonApplication rec {
>      pyyaml
>      qrcode
>      requests
> -    ruamel-yaml
> +    (ruamel-yaml.overrideAttrs (old: {

This is not allowed. Put it in `overrideScope` instead.
