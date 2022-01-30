From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alejandra: init at unstable 2022-01-30
Date: Sun, 30 Jan 2022 18:08:08 +0000
Message-ID: <157380.rc795224007@nixpkgs.nixlore.dev>
In-Reply-To: <157380.patch.6239d0a67cf1@nixpkgs.nixlore.dev>
References: <157380@nixpkgs.nixlore.dev> <157380.patch.6239d0a67cf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157380#discussion_r795224007
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/alejandra/default.nix b/pkgs/tools/nix/alejandra/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "kamadorueda";
> +    repo = "alejandra";
> +    rev = "b72274b052ae06cbe60a97d623829b1458369cc2";
> +    sha256 = "sha256-snq9C/a/53VivFcLNvdeKwVmPBXbcVzbbjTB+iULFUc=";
> +  };
> +
> +  cargoSha256 = "sha256-/JzATzRhNexmyjtgjHVkw8LVyr4PdIdPJfUGXz4pZbQ=";

Here it could be more maintainable to use the same cargo.lock that ${src} contains

like this: `cargoLock.lockFile = "${src}/Cargo.lock"`, this way you don't have to enter a hash manually

https://github.com/kamadorueda/alejandra/blob/c07a964d8ae8d283f4c270bd26bbd391d274f729/flake.nix#L42
