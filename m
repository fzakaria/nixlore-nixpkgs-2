From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwup: 1.5.2 -> 1.8.3
Date: Thu, 28 Jan 2021 14:00:37 +0000
Message-ID: <111006.rc566115342@nixpkgs.nixlore.dev>
In-Reply-To: <111006.patch.4630d6f37b5d@nixpkgs.nixlore.dev>
References: <111006@nixpkgs.nixlore.dev> <111006.patch.4630d6f37b5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111006#discussion_r566115342
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fwup/default.nix b/pkgs/tools/misc/fwup/default.nix
> @@ -1,26 +1,49 @@
> [...]
> +
>    patches = lib.optional stdenv.isDarwin [ ./fix-testrunner-darwin.patch ];
>  
>    nativeBuildInputs = [ pkg-config autoreconfHook makeWrapper ];
> +
>    buildInputs = [ zlib lzma bzip2 libconfuse libsodium libarchive ]
>      ++ lib.optionals stdenv.isDarwin [
>        darwin.apple_sdk.frameworks.DiskArbitration

```suggestion
      DiskArbitration
```

darwin should not be used as an input. Please inherit DiskArbitration from top level.
