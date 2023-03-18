From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-ps-rs: init at 6.5.0
Date: Sat, 18 Mar 2023 13:53:16 +0000
Message-ID: <221183.rc1141022934@nixpkgs.nixlore.dev>
In-Reply-To: <221183.rc1136766366@nixpkgs.nixlore.dev>
References: <221183@nixpkgs.nixlore.dev> <221183.rc1136766366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221183#discussion_r1141022934
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/git-ps-rs/default.nix b/pkgs/development/tools/git-ps-rs/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, dbus
> +, openssl }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "git-ps-rs";
> +  version = "6.5.0";
> +
> +  nativeBuildInputs = [ pkg-config libgpg-error gpgme dbus ];

You are correct that for the build of `git-ps-rs` it is not needed, but this is what happens when I move it to buildInputs:
```
nix-repl> :b git-ps-rs
error: builder for '/nix/store/15vk6cgw6n9565hgvxf31rbx71ic6jfd-git-ps-rs-6.5.0.drv' failed with exit code 101;
       last 10 log lines:
       >   cargo:rerun-if-env-changed=LIBGPG_ERROR_LIB_DIR
       >   cargo:rerun-if-env-changed=LIBGPG_ERROR_LIBS
       >   cargo:rerun-if-env-changed=LIBGPG_ERROR_CONFIG
       >
       >   --- stderr
       >   running: "sh" "-c" "gpg-error-config --version"
       >   sh: line 1: gpg-error-config: command not found
       >   command did not execute successfully, got: exit status: 127
       >   Error: ()
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run 'nix log /nix/store/15vk6cgw6n9565hgvxf31rbx71ic6jfd-git-ps-rs-6.5.0.drv'.
```
