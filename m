From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Thu, 19 May 2022 22:37:25 +0000
Message-ID: <162484.rc877592101@nixpkgs.nixlore.dev>
In-Reply-To: <162484.rc875963044@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.rc875963044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r877592101
X-GitHub-Login: jappeace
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

I deleted this
