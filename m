From: "vkleen" <vkleen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linux (powerpc)
Date: Tue, 04 Apr 2023 19:55:41 +0000
Message-ID: <224694.c1496515884@nixpkgs.nixlore.dev>
In-Reply-To: <224694@nixpkgs.nixlore.dev>
References: <224694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224694#issuecomment-1496515884
X-GitHub-Login: vkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, I managed to get a working kernel derivation for Power9 with
```
kernelPackages = pkgs.linuxKernel.packageAliases.linux_latest.extend
    (final: prev: lib.optionalAttrs pkgs.stdenv.hostPlatform.isPower64 {
      kernel = lib.makeOverridable
        (args:
          let
            kernel = prev.kernel.override args;
          in
          kernel.overrideAttrs (o: {
            buildFlags = o.buildFlags ++ [ "modules" "zImage" ];
            installFlags = o.installFlags ++ [ "KBUILD_IMAGE=$(boot)/zImage" ];
            installTargets = [ "install" ];
            postFixup = (o.postFixup or "") + ''
              strip -s $out/zImage
            '';
            inherit (kernel) passthru;
          }))
        { };
    });
```
Just setting building a zImage without fully stripping it afterwards wasn't enough. There still was a reference to `$dev` in the debug info somewhere.
