From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] azure-functions-core-tools: build from source + update to 4.0.5413
Date: Mon, 02 Oct 2023 17:08:08 +0000
Message-ID: <258202.rc1342948047@nixpkgs.nixlore.dev>
In-Reply-To: <258202.patch.6fedcb4fe157@nixpkgs.nixlore.dev>
References: <258202@nixpkgs.nixlore.dev> <258202.patch.6fedcb4fe157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258202#discussion_r1342948047
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/azure-functions-core-tools/default.nix b/pkgs/development/tools/azure-functions-core-tools/default.nix
> @@ -1,94 +1,45 @@
> [...]
> -      curl
> -      zlib
> -      icu
> -      openssl
> -    ];
> +  postPatch = ''
> +    substituteInPlace src/Azure.Functions.Cli/Common/CommandChecker.cs \
> +      --replace "CheckExitCode(\"/bin/bash" "CheckExitCode(\"/bin/sh"

I'm not sure, but maybe i'd be better to replace it with a full `/nix/store` path instead of `/bin/sh`?

you can get the shell path from `stdenv.shell`
