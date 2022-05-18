From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 18 May 2022 14:22:22 +0000
Message-ID: <162484.rc875963044@nixpkgs.nixlore.dev>
In-Reply-To: <162484.r977050757@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.r977050757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r875963044
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/config.nix b/nixos/modules/services/web-servers/keter/config.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  # If things are expected to change often, put it in the bundle!
> +  bundle = callPackage ./bundle.nix
> +    (bundleCfg // { exePkg = executable; });
> +
> +  executable = writeShellScriptBin "${bundleCfg.executable}" ''
> +    #!/usr/bin/env bash
> +    export PATH=$PATH:${lib.makeBinPath [ coreutils ]}

Why do you need coreutils? You're only using shell builtins.
