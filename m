From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rPackages.rJava does not build with Azul JDK
Date: Tue, 19 Jan 2021 23:52:37 +0000
Message-ID: <109419.c763218796@nixpkgs.nixlore.dev>
In-Reply-To: <109419@nixpkgs.nixlore.dev>
References: <109419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109419#issuecomment-763218796
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running ` nix-shell --pure -p rPackages.rJava --keep-failed` preserved the `config.log` so it is clear what the issue is:
```
In file included from conftest.c:30:                                                                                                                                             
/nix/store/3xlg2rn1mkpypxd2xvz26xrlgfrbrmnr-zulu-8.48.0.53/include/jni.h:45:10: fatal error: jni_md.h: No such file or directory                                                 
   45 | #include "jni_md.h"                                                                                                                                                      
      |          ^~~~~~~~~~                                                                                                                                                      
compilation terminated.    
```
which is (partly) what https://github.com/NixOS/nixpkgs/issues/106716 is about.

So as a workaround I am using this overlay where I added the symlinks to the `installPhase` from https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/zulu/8.nix:
```
self: super:
with super; {
  zulu8 = super.zulu8.overrideAttrs (attrs: {

    installPhase = ''
      mkdir -p $out
      cp -r ./* "$out/"

      jrePath="$out/jre"

      rpath=$rpath''${rpath:+:}$jrePath/lib/amd64/jli
      rpath=$rpath''${rpath:+:}$jrePath/lib/amd64/server
      rpath=$rpath''${rpath:+:}$jrePath/lib/amd64/xawt
      rpath=$rpath''${rpath:+:}$jrePath/lib/amd64

      # set all the dynamic linkers
      find $out -type f -perm -0100 \
        -exec patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
        --set-rpath "$rpath" {} \;

      find $out -name "*.so" -exec patchelf --set-rpath "$rpath" {} \;

      mkdir -p $out/nix-support
      printWords ${setJavaClassPath} > $out/nix-support/propagated-build-inputs

      # jni.h expects jni_md.h to be in the header search path.
      ln -s $out/include/linux/*_md.h $out/include/

      # Set JAVA_HOME automatically.
      cat <<EOF >> $out/nix-support/setup-hook
      if [ -z "\''${JAVA_HOME-}" ]; then export JAVA_HOME=$out; fi
      EOF
    '';
  });
}
```
