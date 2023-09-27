From: "SamirTalwar" <SamirTalwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unixODBCDrivers.msodbcsql18: init at 18.1.1.1
Date: Wed, 27 Sep 2023 20:49:09 +0000
Message-ID: <197607.rc1339197888@nixpkgs.nixlore.dev>
In-Reply-To: <197607.rc1338779964@nixpkgs.nixlore.dev>
References: <197607@nixpkgs.nixlore.dev> <197607.rc1338779964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197607#discussion_r1339197888
X-GitHub-Login: SamirTalwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
> @@ -181,6 +181,104 @@
> [...]
> +      version = "${versionMajor}.${versionMinor}.${versionAdditional}${versionSuffix}";
> +
> +      versionMajor = "18";
> +      versionMinor = "1";
> +      versionAdditional = "1.1";
> +      versionSuffix = lib.strings.optionalString stdenv.targetPlatform.isLinux "-1";
> +
> +    src =

I like this.

Happy to use `hash = "sha256:..."`; I wasn't aware of it. I kept the base-64 encoding because that's what `nix-prefetch-url` gives me.
