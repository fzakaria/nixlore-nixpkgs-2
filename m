From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-output-monitor: Add nom-build script
Date: Wed, 03 Mar 2021 01:49:58 +0000
Message-ID: <114903.rc586045802@nixpkgs.nixlore.dev>
In-Reply-To: <114903.rc586007352@nixpkgs.nixlore.dev>
References: <114903@nixpkgs.nixlore.dev> <114903.rc586007352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114903#discussion_r586045802
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nix-output-monitor/default.nix b/pkgs/tools/nix/nix-output-monitor/default.nix
> @@ -25,6 +26,10 @@ mkDerivation {
>      ansi-terminal async attoparsec base containers directory HUnit mtl
>      nix-derivation process relude stm text time unix
>    ];
> +  postInstall = ''
> +    echo -e "#!/bin/sh\n${expect}/bin/unbuffer nix-build \"\$@\" 2>&1 | exec $out/bin/nom" > $out/bin/nom-build

This would probably also be a bit cleaner if written using a here-doc. At a bare minimum, I don’t see why this is using the `-e` flag to `echo`. And the shebang should probably be `#!${runtimeShell}`.
