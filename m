From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crc: init at 2.4.1
Date: Thu, 28 Jul 2022 09:57:58 +0000
Message-ID: <173681.rc932021427@nixpkgs.nixlore.dev>
In-Reply-To: <173681.patch.6ac3297217ab@nixpkgs.nixlore.dev>
References: <173681@nixpkgs.nixlore.dev> <173681.patch.6ac3297217ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173681#discussion_r932021427
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/crc/default.nix b/pkgs/applications/networking/cluster/crc/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  # tests are currently broken on aarch64-darwin
> +  # https://github.com/code-ready/crc/issues/3237
> +  doCheck = !(stdenv.isDarwin && stdenv.isAarch64);
> +  checkFlags = [ "-args --crc-binary=$out/bin/crc" ];
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = crc;
> +    command = "crc version";

```suggestion
    command = ''
      export HOME=$(mktemp -d)
      crc version
    '';
```

```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3j6vcpmgh2dl6lp9hsza95xsndjb3pp8-crc-2.4.1
shrinking /nix/store/3j6vcpmgh2dl6lp9hsza95xsndjb3pp8-crc-2.4.1/bin/windows
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
shrinking /nix/store/3j6vcpmgh2dl6lp9hsza95xsndjb3pp8-crc-2.4.1/bin/crc
strip is /nix/store/2vqbkw1s50pvk970k06wkzialgk7jp7v-gcc-wrapper-11.3.0/bin/strip
stripping (with command strip and flags -S) in /nix/store/3j6vcpmgh2dl6lp9hsza95xsndjb3pp8-crc-2.4.1/bin 
patching script interpreter paths in /nix/store/3j6vcpmgh2dl6lp9hsza95xsndjb3pp8-crc-2.4.1
checking for references to /build/ in /nix/store/3j6vcpmgh2dl6lp9hsza95xsndjb3pp8-crc-2.4.1...
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
building '/nix/store/0imni3593ijr3c22qswpp6nsr4a9avzs-crc-2.4.1-test-version.drv'...
crc version returned a non-zero exit code.
time="2022-07-27T21:45:32Z" level=fatal msg="mkdir /homeless-shelter: permission denied"
error: builder for '/nix/store/0imni3593ijr3c22qswpp6nsr4a9avzs-crc-2.4.1-test-version.drv' failed with exit code 1;
```
