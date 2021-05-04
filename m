From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnixxml: fix build, enable tests, fix cross-compile
Date: Tue, 04 May 2021 10:07:38 +0000
Message-ID: <121533.rc625661068@nixpkgs.nixlore.dev>
In-Reply-To: <121533.rc625159092@nixpkgs.nixlore.dev>
References: <121533@nixpkgs.nixlore.dev> <121533.rc625159092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121533#discussion_r625661068
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnixxml/default.nix b/pkgs/development/libraries/libnixxml/default.nix
> @@ -11,17 +11,36 @@ stdenv.mkDerivation {
>      sha256 = "sha256-HKQnCkO1TDs1e0MDil0Roq4YRembqRHQvb7lK3GAftQ=";
>    };
>  
> -  preConfigure = ''
> +  postPatch = ''
>      ./bootstrap
> +
> +    # Remove test that fails to prevent test failure.

`preBuild` is even later than `preConfigure`. The problem is that the `autoreconfHook` errors out due to something `bootstrap` is supposed to do.

@Mindavi If you check the bootstrap script, you'll find the line that fixes your problem:

```sh
ln -s README.md README
```

Since bootstrap also invokes `autoreconf`, you should either

- do that symlink in `postPatch` / `preAutoreconf` and never call `bootstrap` or
- drop `autoreconfHook`, add regular `autoreconf` & whatever's needed and move `bootstrap` to `preConfigure`
