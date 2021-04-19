From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] himalaya: init at 0.2.6
Date: Mon, 19 Apr 2021 11:48:17 +0000
Message-ID: <119852.rc615777531@nixpkgs.nixlore.dev>
In-Reply-To: <119852.rc615696610@nixpkgs.nixlore.dev>
References: <119852@nixpkgs.nixlore.dev> <119852.rc615696610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119852#discussion_r615777531
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/himalaya/default.nix b/pkgs/applications/networking/mailreaders/himalaya/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    $out/bin/himalaya completion fish > $out/completions/himalaya.fish
> +    installShellCompletion --fish $out/completions/himalaya.fish
> +
> +    $out/bin/himalaya completion zsh > $out/completions/_himalaya
> +    installShellCompletion --zsh $out/completions/_himalaya
> +
> +    rm -r $out/completions
> +  '';

Doesn't look like it, some library they use dynamically generates them.

It definitely breaks cross-compilation though.

```
bt1cn@pcclu01:~/devel/nixpkgs$ nix-build . -A pkgsCross.aarch64-multiplatform.himalaya
…
   Compiling lettre v0.10.0-beta.3
   Compiling toml v0.5.8
   Compiling himalaya v0.2.6 (/build/source)
    Finished release [optimized] target(s) in 2m 02s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
installing
Executing cargoInstallHook
/nix/store/11r443cfz2pnv2w8cp9jmmbxrabwbw4v-stdenv-linux/setup: line 84: /nix/store/1mn2v71dihhyh2gi16mjg822j0fnw030-himalaya-0.2.6-aarch64-unknown-linux-gnu/bin/himalaya: No such file or directory
builder for '/nix/store/36gr1fp7n41a3f31vanawc8i2vvf5xj5-himalaya-0.2.6-aarch64-unknown-linux-gnu.drv' failed with exit code 127
error: build of '/nix/store/36gr1fp7n41a3f31vanawc8i2vvf5xj5-himalaya-0.2.6-aarch64-unknown-linux-gnu.drv' failed

bt1cn@pcclu01:~/devel/nixpkgs$ file /nix/store/1mn2v71dihhyh2gi16mjg822j0fnw030-himalaya-0.2.6-aarch64-unknown-linux-gnu/bin/himalaya
/nix/store/1mn2v71dihhyh2gi16mjg822j0fnw030-himalaya-0.2.6-aarch64-unknown-linux-gnu/bin/himalaya: ELF 64-bit LSB shared object, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /nix/store/fjkh3sqz7z5n47na17zsd4wg9x9xypx4-glibc-2.32-40-aarch64-unknown-linux-gnu/lib/ld-linux-aarch64.so.1, for GNU/Linux 2.6.32, with debug_info, not stripped

bt1cn@pcclu01:~/devel/nixpkgs$ arch
x86_64
```

I think it would be better to add an option for this and enable it by default if buildPlatform == hostPlatform. Something like this:

```patch
-{ lib, stdenv, rustPlatform, fetchFromGitHub, openssl, pkg-config, installShellFiles }:
+{ lib, stdenv, rustPlatform, fetchFromGitHub, openssl, pkg-config, installShellFiles, enableCompletions ? stdenv.hostPlatform == stdenv.buildPlatform }:
```

```patch
-  postInstall = ''
+  postInstall = lib.optionalString enableCompletions ''
```
