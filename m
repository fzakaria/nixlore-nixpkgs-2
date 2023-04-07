From: "taylor1791" <taylor1791@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-lambda: from 0.13.0 to 0.18.1
Date: Fri, 07 Apr 2023 05:37:02 +0000
Message-ID: <224814.rc1160448941@nixpkgs.nixlore.dev>
In-Reply-To: <224814.rc1159074423@nixpkgs.nixlore.dev>
References: <224814@nixpkgs.nixlore.dev> <224814.rc1159074423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224814#discussion_r1160448941
X-GitHub-Login: taylor1791
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-lambda/default.nix b/pkgs/development/tools/rust/cargo-lambda/default.nix
> @@ -10,13 +10,13 @@
> [...]
>      owner = pname;
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-JwrTwCn4qXcjXjy4cPYM3WCblJS0J5Xxnc6WESMwCpU=";
> +    sha256 = "sha256-un+GQflxhMHCMH5UEeUVsYx59ryn7MR4ApooeOuhccc=";
>    };
>  
>    cargoSha256 = "sha256-p3q5S6IFQQgNp/MHGSUE1DVLFyMLWDTv/dxrUACKSWo=";

I didn't realize a git dependency was added. If you replace `cargoSha256` with the following cargo-lambda builds again.

```nix
  cargoLock = {
    lockFile = "${src}/Cargo.lock";

    outputHashes = {
      "cargo-test-macro-0.1.0" = "sha256-XvTKAbP/r1BthpEM84CYZ2yfJczxqzscGkN4JXLgvfA=";
    };
  };
```

However, the test phase is failing with the following error. I tried a few things and I ran out of time to try and fix it today. 
```
 run pkg_config fail: "Could not run `\"pkg-config\" \"--libs\" \"--cflags\" \"openssl\"`\nThe pkg-config command could not be found.\n\nMost likely, you need to install a pkg-config package for your OS.\nTry `apt install pkg-config`, or `yum install pkg-config`,\nor `pkg install pkg-config`, or `apk add pkgconfig` depending on your distribution.\n\nIf you've already installed it, ensure the pkg-config command is one of the\ndirectories in the PATH environment variable.\n\nIf you did not expect this build to link to a pre-installed system library,\nthen check documentation of the openssl-sys crate for an option to\nbuild the library from source, or disable features or dependencies\nthat require pkg-config."
```

Along the way I set the hashes to `""` and received errors like this.
```
error: hash mismatch in fixed-output derivation '/nix/store/gg20b50c9jxfy4iqivmzm85gl7igvm8k-source.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-un+GQflxhMHCMH5UEeUVsYx59ryn7MR4ApooeOuhccc=
error: 1 dependencies of derivation '/nix/store/xcqplai1jqxwjcw9ax9v4w8fbc9y91jy-cargo-lambda-0.18.1.drv' failed to bui
```

Regarding downloading dev dependencies. One obvious reason is because the tests are run during the check phase.

Regarding the static binaries. I didn't use them because I was pattern matching. For example [cargo-hack](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/rust/cargo-hack/default.nix) provides [static binaries](https://github.com/taiki-e/cargo-hack/releases), although not as complete as [cargo-lambda](https://github.com/cargo-lambda/cargo-lambda/releases), and they still build from source. Generally speaking, I get the impression that nixpkgs prefers to build from source when possible. I don't want to presume the reasons why.
