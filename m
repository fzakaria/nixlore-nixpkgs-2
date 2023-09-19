From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runInMkShell: init
Date: Tue, 19 Sep 2023 17:37:37 +0000
Message-ID: <256153.rc1330492037@nixpkgs.nixlore.dev>
In-Reply-To: <256153.r1633865483@nixpkgs.nixlore.dev>
References: <256153@nixpkgs.nixlore.dev> <256153.r1633865483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256153#discussion_r1330492037
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkshellwrapper/default.nix b/pkgs/build-support/mkshellwrapper/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +  staticPath = "${dirOf shell}:${lib.makeBinPath [ builder coreutils ]}";
> +
> +  env = drvEnv // {
> +    # https://github.com/NixOS/nix/blob/2.8.0/src/libstore/build/local-derivation-goal.cc#L1027-L1030
> +    # PATH = "/path-not-set";
> +    # Allows calling bash and `buildDerivation` as the Cmd
> +    PATH = staticPath;
> +

Drop this empty line as this is not required.
