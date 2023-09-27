From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unixODBCDrivers.msodbcsql18: init at 18.1.1.1
Date: Wed, 27 Sep 2023 15:26:33 +0000
Message-ID: <197607.rc1338791102@nixpkgs.nixlore.dev>
In-Reply-To: <197607.patch.99b626128c7e@nixpkgs.nixlore.dev>
References: <197607@nixpkgs.nixlore.dev> <197607.patch.99b626128c7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197607#discussion_r1338791102
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
> @@ -181,6 +181,104 @@
>      };
>    };
>  
> +  msodbcsql18 = stdenv.mkDerivation rec {

I'm pretty sure, [`nix-update`](https://github.com/Mic92/nix-update) commonly used by Nix users, would be able to parse this file and this derivation better if you had written something like this:

```suggestion
  msodbcsql18 = stdenv.mkDerivation(finalAttrs: {
    pname = "msodbcsql18";
    version = "18.1.1.1";
```

Then, put in the passthru, all of the `version[A-Z]` attributes as so:

```nix
    versionMajor = lib.versions.major finalAttrs.version;
    versionMinor = lib.versions.minor finalAttrs.version;
    versionAdditional = lib.versions.patch finalAttrs.version;
```

Thought it might not work exactly as the current attributes... Perhaps `lib.versions.splitVersion` should be used for `versionAdditional`.

Note also, that all arguments to `mkDerivation`, should be indented with 4 spaces, not 6.
