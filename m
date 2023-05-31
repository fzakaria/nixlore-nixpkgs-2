From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtx: init at 1.30.5
Date: Wed, 31 May 2023 19:58:11 +0000
Message-ID: <218450.rc1212246841@nixpkgs.nixlore.dev>
In-Reply-To: <218450.patch.66cbf0144b06@nixpkgs.nixlore.dev>
References: <218450@nixpkgs.nixlore.dev> <218450.patch.66cbf0144b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218450#discussion_r1212246841
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rtx/default.nix b/pkgs/tools/misc/rtx/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  buildInputs = lib.optionals stdenvNoCC.isDarwin [ Security ];
> +
> +  # see for reference: https://github.com/jdxcode/rtx/blob/main/default.nix
> +  prePatch = ''
> +    substituteInPlace ./test/data/plugins/**/bin/* \
> +      --replace '#!/usr/bin/env bash' '#!${bash}/bin/bash'
> +    substituteInPlace ./src/fake_asdf.rs ./src/cli/reshim.rs \
> +      --replace '#!/bin/sh' '#!${bash}/bin/sh'

Those look like shebangs, if so why is not patchShebang used?
