From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unixODBCDrivers.msodbcsql18: init at 18.1.1.1
Date: Thu, 28 Sep 2023 09:09:48 +0000
Message-ID: <197607.rc1339791209@nixpkgs.nixlore.dev>
In-Reply-To: <197607.rc1338769400@nixpkgs.nixlore.dev>
References: <197607@nixpkgs.nixlore.dev> <197607.rc1338769400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197607#discussion_r1339791209
X-GitHub-Login: doronbehar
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

> I would prefer to keep it as-is; I find staggered conditions like this, where something inside the block is indented less than the thing outside the block, quite hard to read.

Within reasonably common & sensible coding style and coherence, it is your right to use whatever indentation and coding style you choose for packages, if you are consistent. The advantage of the indentation I suggested, is that it minimizes diffs in case lines from one platform are moved to other platforms / conditions etc.
