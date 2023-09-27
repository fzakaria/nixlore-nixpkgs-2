From: "SamirTalwar" <SamirTalwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unixODBCDrivers.msodbcsql18: init at 18.1.1.1
Date: Wed, 27 Sep 2023 20:41:52 +0000
Message-ID: <197607.rc1339190351@nixpkgs.nixlore.dev>
In-Reply-To: <197607.rc1338769400@nixpkgs.nixlore.dev>
References: <197607@nixpkgs.nixlore.dev> <197607.rc1338769400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197607#discussion_r1339190351
X-GitHub-Login: SamirTalwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
> @@ -181,6 +181,104 @@
> [...]
> +        [
> +          dpkg
> +          patchelf
> +        ];
> +
> +      unpackPhase = lib.strings.optionalString stdenv.targetPlatform.isLinux "dpkg -x $src ./";
> +
> +      installPhase =

I would prefer to keep it as-is; I find staggered conditions like this, where something inside the block is indented less than the thing outside the block, quite hard to read.
