From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-ld: init at 1.0.0 + nixos module
Date: Mon, 21 Mar 2022 10:06:33 +0000
Message-ID: <164260.rc830931419@nixpkgs.nixlore.dev>
In-Reply-To: <164260.rc828416851@nixpkgs.nixlore.dev>
References: <164260@nixpkgs.nixlore.dev> <164260.rc828416851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164260#discussion_r830931419
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nix-ld/default.nix b/pkgs/os-specific/linux/nix-ld/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +      basename $(< ${stdenv.cc}/nix-support/dynamic-linker) > $out/nix-support/ld-name
> +    '';
> +
> +    passthru.tests.nix-ld = nixosTests.nix-ld;
> +    passthru.ldPath = let
> +      libDir = if stdenv.system == "x86_64-linux" ||
> +                  stdenv.system == "mips64-linux" ||
> +                  stdenv.system == "powerpc64le-linux"

Nope:

```
╭─[joerg@yasmin]─[~]──[nixos-generators]─[28s]
╰─ % docker run -ti ubuntu
Unable to find image 'ubuntu:latest' locally
latest: Pulling from library/ubuntu
57d0418fe9dc: Pull complete
Digest: sha256:bea6d19168bbfd6af8d77c2cc3c572114eb5d113e6f422573c93cb605a0e2ffb
Status: Downloaded newer image for ubuntu:latest
uname -a
root@e76d10ee1baf:/# uname -a
Linux e76d10ee1baf 5.10.102 #1-NixOS SMP Wed Feb 23 11:01:08 UTC 2022 aarch64 aarch64 aarch64 GNU/Linux
root@e76d10ee1baf:/# ls -la /lib64
ls: cannot access '/lib64': No such file or directory
root@e76d10ee1baf:/# ls -la /lib
lrwxrwxrwx 1 root root 7 Mar 16 17:21 /lib -> usr/lib
root@e76d10ee1baf:/#
```

lib64 is a multi-lib support thing.
