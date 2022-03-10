From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jless: 0.7.2 -> 0.8.0
Date: Thu, 10 Mar 2022 12:10:45 +0000
Message-ID: <163550.rc823652804@nixpkgs.nixlore.dev>
In-Reply-To: <163550.rc823639595@nixpkgs.nixlore.dev>
References: <163550@nixpkgs.nixlore.dev> <163550.rc823639595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163550#discussion_r823652804
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jless/default.nix b/pkgs/development/tools/jless/default.nix
> @@ -1,21 +1,27 @@
> [...]
> -    sha256 = "sha256-IK+EllkctdhIYuzj7eLjadxKoutICPeSXAjLMFiRjmo=";
> +    sha256 = "sha256-NB/s29M46mVhTsJWFYnBgJjSjUVbfdmuz69VdpVuR7c=";
>    };
>  
> -  cargoSha256 = "sha256-CAyKWwtMq5UOODVRrpVHrhlep2wqG434dMGeYV2FSZY=";
> +  cargoSha256 = "sha256-cPj9cTRhWK/YU8Cae63p4Vm5ohB1IfGL5fu7yyFGSXA=";
> +
> +  nativeBuildInputs = lib.optionals stdenv.isLinux [ python3 ];

Used by the `xcb` crate build script.

```
error: failed to run custom build command for `xcb v0.8.2`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/xcb-3c81a55243ac910b/build-script-build` (exit status: 101)
  --- stderr
  thread 'main' panicked at 'Unable to find build dependency python3: Os { code: 2, kind: NotFound, message: "No such file or directory" }', /build/jless-0.8.0-vendor.tar.gz/xcb/build.rs:73:22
```
