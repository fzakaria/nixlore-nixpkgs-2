From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foonathan-memory: init at 0.7-3
Date: Sun, 26 Nov 2023 21:08:55 +0000
Message-ID: <254526.rc1405477559@nixpkgs.nixlore.dev>
In-Reply-To: <254526.patch.c5b2dd9e8d2e@nixpkgs.nixlore.dev>
References: <254526@nixpkgs.nixlore.dev> <254526.patch.c5b2dd9e8d2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254526#discussion_r1405477559
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foonathan-memory/package.nix b/pkgs/by-name/fo/foonathan-memory/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  version = builtins.replaceStrings [ "-" ] [ "." ] version;
> +
> +  src = fetchFromGitHub {
> +    owner = "foonathan";
> +    repo = "memory";
> +    rev = "v${version}";
> +    hash = "sha256-nLBnxPbPKiLCFF2TJgD/eJKJJfzktVBW3SRW2m3WK/s=";
> +  };

In the spirit of `mkDerivation (finalAttrs { ... })`, this could be written something like:

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "foonathan-memory";
  version = builtins.replaceStrings [ "v" "-" ] [ "" "." ] finalAttrs.src.rev;

  src = fetchFromGitHub {
    owner = "foonathan";
    repo = "memory";
    rev = "v0.7-3";
    hash = "sha256-nLBnxPbPKiLCFF2TJgD/eJKJJfzktVBW3SRW2m3WK/s=";
  };
```

Or should `version` be written the same as upstream does?

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "foonathan-memory";
  version = "0.7-3";

  src = fetchFromGitHub {
    owner = "foonathan";
    repo = "memory";
    rev = "v${finalAttrs.version}";
    hash = "sha256-nLBnxPbPKiLCFF2TJgD/eJKJJfzktVBW3SRW2m3WK/s=";
  };
```
