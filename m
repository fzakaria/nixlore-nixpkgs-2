From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fiji: init at 20201104-1356
Date: Thu, 11 Nov 2021 14:20:30 +0000
Message-ID: <145027.rc747538406@nixpkgs.nixlore.dev>
In-Reply-To: <145027.rc747525498@nixpkgs.nixlore.dev>
References: <145027@nixpkgs.nixlore.dev> <145027.rc747525498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145027#discussion_r747538406
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/fiji/default.nix b/pkgs/applications/graphics/fiji/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +    mkdir -p $out/{bin,fiji,share/pixmaps}
> +
> +    cp -R * $out/fiji
> +    rm -f $out/fiji/jars/imagej-updater-*.jar
> +
> +    # Disgusting hack to stop a local desktop entry being created
> +    makeWrapper ${runtimeShell} $out/bin/fiji \

The `--dry-run` causes it to print the command that it would run, without actually doing anything. I invoke it with `--dry-run` to get this command, then `exec` it.
```
$ ./result/fiji/ImageJ-linux64 --dry-run
java -Dpython.cachedir.skip=true -Dplugins.dir=/nix/store/xy6fykx0ddr9kzxgzib9j1y3zc4yzv2c-fiji-20201104-1356/fiji -Xmx5381m -Dimagej.splash=true -Djava.class.path=/nix/store/xy6fykx0ddr9kzxgzib9j1y3zc4yzv2c-fiji-20201104-1356/fiji/jars/imagej-launcher-6.0.0.jar -Dimagej.dir=/nix/store/xy6fykx0ddr9kzxgzib9j1y3zc4yzv2c-fiji-20201104-1356/fiji -Dij.dir=/nix/store/xy6fykx0ddr9kzxgzib9j1y3zc4yzv2c-fiji-20201104-1356/fiji -Dfiji.dir=/nix/store/xy6fykx0ddr9kzxgzib9j1y3zc4yzv2c-fiji-20201104-1356/fiji -Dfiji.executable=./result/fiji/ImageJ-linux64 -Dij.executable=./result/fiji/ImageJ-linux64 -Djava.library.path=/nix/store/6sfs2ns86fijzkm1phqrs49qx5bz0z0s-sane-config/lib/sane:/nix/store/rcnb5lclnj3vs6q8na47f038vzhaa3bv-pipewire-0.3.36-jack/lib:/nix/store/xy6fykx0ddr9kzxgzib9j1y3zc4yzv2c-fiji-20201104-1356/fiji/lib/linux64:/nix/store/xy6fykx0ddr9kzxgzib9j1y3zc4yzv2c-fiji-20201104-1356/fiji/mm/linux64 -Dscijava.context.strict=false -Dpython.console.encoding=UTF-8 net.imagej.launcher.ClassLauncher -ijjarpath jars -ijjarpath plugins net.imagej.Main
```
I also just realise the hack as-is doesn't pass through user parameters at all. I need to change it to something like this:
```nix

     # Disgusting hack to stop a local desktop entry being created
    cat <<EOF > $out/bin/.fiji-launcher-hack
    #!${runtimeShell}
    exec \$($out/fiji/ImageJ-linux64 --dry-run "\$@")
    EOF
    chmod +x $out/bin/.fiji-launcher-hack

    makeWrapper $out/bin/.fiji-launcher-hack $out/bin/fiji \
      --prefix PATH : ${lib.makeBinPath [ jdk11 ]} \
      --set JAVA_HOME ${jdk11.home}
```
