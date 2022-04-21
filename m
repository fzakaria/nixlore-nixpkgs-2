From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubihsm-shell: init at 2.3.1
Date: Thu, 21 Apr 2022 23:52:07 +0000
Message-ID: <169645.rc855670645@nixpkgs.nixlore.dev>
In-Reply-To: <169645.rc855663892@nixpkgs.nixlore.dev>
References: <169645@nixpkgs.nixlore.dev> <169645.rc855663892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169645#discussion_r855670645
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/yubihsm-shell/default.nix b/pkgs/tools/security/yubihsm-shell/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    sha256 = "sha256-D0kXiwc+i6mKA4oHuHjgXUmLMsmY5o/VI+1aCWtNjC0=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config cmake openssl help2man ];
> +
> +  buildInputs = [ libusb libedit curl gengetopt pcsclite ];
> +
> +  # help2man fails due to their cmake configuration

```
yubihsm-shell> [ 32%] Building manpage for yubihsm-auth
yubihsm-shell> help2man: can't get `--help' info from ./yubihsm-auth
yubihsm-shell> Try `--no-discard-stderr' if option outputs to stderr
yubihsm-shell> make[2]: *** [yubihsm-auth/CMakeFiles/yubihsm-auth-man.dir/build.make:73: yubihsm-auth/yubihsm-auth.1] Error 127
yubihsm-shell> make[1]: *** [CMakeFiles/Makefile2:707: yubihsm-auth/CMakeFiles/yubihsm-auth-man.dir/all] Error 2
yubihsm-shell> make[1]: *** Waiting for unfinished jobs....
yubihsm-shell> [ 32%] Built target yubihsm
yubihsm-shell> make: *** [Makefile:146: all] Error 2
```
