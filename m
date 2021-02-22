From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/step-ca: Declarative step-ca service
Date: Mon, 22 Feb 2021 13:53:29 +0000
Message-ID: <112322.rc580265192@nixpkgs.nixlore.dev>
In-Reply-To: <112322.rc579897832@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev> <112322.rc579897832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322#discussion_r580265192
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/step-ca/default.nix b/pkgs/tools/security/step-ca/default.nix
> @@ -2,29 +2,43 @@
> [...]
> +  nativeBuildInputs = lib.optional hsmSupport pkg-config;
>  
> -  buildInputs =
> -    lib.optional stdenv.isLinux (lib.getDev pcsclite)
> -    ++ lib.optional stdenv.isDarwin PCSC;
> +  buildInputs = lib.optional hsmSupport
> +    (lib.optional stdenv.isLinux (lib.getDev pcsclite)
> +      ++ lib.optional stdenv.isDarwin PCSC);

@SuperSandro2000 This leads to
```bash
builder for '/nix/store/ryg7969vam518gicqlq8n0gbyhxyyzsf-step-ca-0.15.8.drv' failed with exit code 1; last 10 log lines:
  github.com/go-piv/piv-go/piv
  # pkg-config --cflags  -- libpcsclite
  Package libpcsclite was not found in the pkg-config search path.
  Perhaps you should add the directory containing `libpcsclite.pc'
  to the PKG_CONFIG_PATH environment variable
  No package 'libpcsclite' found
  pkg-config: exit status 1
  go.step.sm/cli-utils/command/version
  internal/profile
  net/http/pprof
```
What about `pcsclite.dev` instead? I have no idea why it doesn't work though as many other packages do the same.
