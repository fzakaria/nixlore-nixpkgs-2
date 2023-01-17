From: "joshuachp" <joshuachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: JetBrains `remote-dev-server`
Date: Tue, 17 Jan 2023 11:49:32 +0000
Message-ID: <153335.c1385306902@nixpkgs.nixlore.dev>
In-Reply-To: <153335@nixpkgs.nixlore.dev>
References: <153335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153335#issuecomment-1385306902
X-GitHub-Login: joshuachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made the following overlay that creates a wrapper for `phpstorm` remote server script. 

The overlay will add a patch to remove the self-contained JBR patching. I also copied the wrapper [jetbrains/linux.nix#L72](https://github.com/cideM/nixpkgs/blob/750bb8057c0b813f076a97b9f9380ee430274257/pkgs/applications/editors/jetbrains/linux.nix#L72) so the required JDK and libraries are set.

With this yuou can use the `phpstorm-remote-dev-server run ...` to start the remote instance.

With a little bit of tweaking could be made generic for all JB IDEs. To use it in a different editor than `phpstorm` you probably have to update the patch file and add the JDK home for the specific IDE.

[phpstorm.patch](https://github.com/NixOS/nixpkgs/files/10434585/phpstorm.patch)

```nix
    (self: super: {
      phpStormRemote = super.jetbrains.phpstorm.overrideAttrs (old: {
        patches = (old.patches or [ ]) ++ [
           phpstorm.patch
        ];
        installPhase = (old.installPhase or "") + ''
          makeWrapper "$out/$pname/bin/remote-dev-server.sh" "$out/bin/phpstorm-remote-dev-server" \
            --prefix PATH : "$out/libexec/phpstorm:${lib.makeBinPath [ pkgs.jdk pkgs.coreutils pkgs.gnugrep pkgs.which pkgs.git ]}" \
            --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath ([
              # Some internals want libstdc++.so.6
              pkgs.stdenv.cc.cc.lib pkgs.libsecret pkgs.e2fsprogs
              pkgs.libnotify
            ])}" \
            --set-default JDK_HOME "$jdk" \
            --set-default ANDROID_JAVA_HOME "$jdk" \
            --set-default JAVA_HOME "$jdk" \
            --set PHPSTORM_JDK "$jdk" \
            --set PHPSTORM_VM_OPTIONS ${old.vmoptsFile}
        '';
      });
    })
```
