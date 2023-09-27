From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unixODBCDrivers.msodbcsql18: init at 18.1.1.1
Date: Wed, 27 Sep 2023 15:18:28 +0000
Message-ID: <197607.rc1338779964@nixpkgs.nixlore.dev>
In-Reply-To: <197607.patch.99b626128c7e@nixpkgs.nixlore.dev>
References: <197607@nixpkgs.nixlore.dev> <197607.patch.99b626128c7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197607#discussion_r1338779964
X-GitHub-Login: doronbehar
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

What many packages do in such situations, is use an attribute set, and construct the `url` and `sha256` according to it. Something like this:

```nix
src = fetchurl {
  url = {
    x86_64-darwin = "...";
    aarch64-darwin = "...";
    x86_64-linux = "....";
    aarch64-linux = "...";
  }.${stdenv.system} or (throw "Unsupported platform")
  hash = {
    # Same here....
  }.${stdenv.system} or (throw "Unsupported platform")
};
```

Note also how I converted the `sha256` to the modern alternative of `hash`.
