From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixFlakes fails to build on aarch64-darwin
Date: Sun, 30 May 2021 18:37:17 +0000
Message-ID: <124814.c851042532@nixpkgs.nixlore.dev>
In-Reply-To: <124814@nixpkgs.nixlore.dev>
References: <124814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124814#issuecomment-851042532
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The attempt above failed because:

1. nix uses mdbook which uses pandoc uses haskell which isn't portable to aarch64 yet. (this overlay hack solved it `pandoc = pkgs.writeShellScriptBin "pandoc" "echo true";` ) 
2. lowdown runtime fails with aarch64

I tried passing x86_64 only for the lowdown binary
```
patchPhase = ''
          substituteInPlace doc/manual/local.mk \
            --replace lowdown ${pkgsX86.lowdown}/bin/lowdown
        '';
```
but later in the build, the os will want to open rosetta when the binary is called

```
 > libc++abi: terminating with uncaught exception of type nix::SysError: error: getting status of /Library/Apple/System/Library/LaunchDaemons/com.apple.oahd.plist: Operation not permitted
       > /nix/store/yz0alyb7mfvqs085p0m8nf808ds27c32-bash-4.4-p23/bin/bash: line 1: 43039 Abort trap: 6           env -i HOME=/dummy NIX_CONF_DIR=/dummy NIX_SSL_CERT_FILE=/dummy/no-ca-bundle.crt NIX_STATE_DIR=/dummy /nix/store/5lhgr8lg29slxjmag3lpgc274q7rclqp-nix-2.4pre20210503_6d2553a/bin/nix show-config --json --experimental-features nix-command > doc/manual/conf-file.json.tmp
       > make: *** [doc/manual/local.mk:61: doc/manual/conf-file.json] Error 134
```
