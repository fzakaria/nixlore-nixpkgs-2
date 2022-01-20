From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] taler-exchange: 0.8.1 -> 0.8.5 and taler-merchant: 0.8.0 -> 0.8.3
Date: Thu, 20 Jan 2022 23:55:41 +0000
Message-ID: <140477.rc789239366@nixpkgs.nixlore.dev>
In-Reply-To: <140477.patch.16afe53ae9ef@nixpkgs.nixlore.dev>
References: <140477@nixpkgs.nixlore.dev> <140477.patch.16afe53ae9ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140477#discussion_r789239366
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/taler/default.nix b/pkgs/applications/networking/taler/default.nix
> @@ -1,57 +1,104 @@
> [...]
> +      find . -name '*.sh' -exec sed -i -e 's%#!/bin/bash%#!${stdenv.shell}%g' -e 's%#!/usr/bin/env bash%#!${stdenv.shell}%g'{} \;
> +    '';
> +    doCheck = false; # `make check` is meant to be run after installation
> +    checkInputs = [ jq ];
> +    doInstallCheck = true;
> +    installCheck = ''
> +      make check
> +    '';

I think we want to use `´checkTarget`` here.
