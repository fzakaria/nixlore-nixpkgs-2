From: "Cloudef" <Cloudef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compilation of freetype fails
Date: Wed, 16 Feb 2022 15:03:33 +0000
Message-ID: <160323.c1041585874@nixpkgs.nixlore.dev>
In-Reply-To: <160323@nixpkgs.nixlore.dev>
References: <160323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160323#issuecomment-1041585874
X-GitHub-Login: Cloudef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workarounded with:
```nix
{}:

rec {
   # https://github.com/NixOS/nixpkgs/pull/113122
   tar = fetchTarball"https://github.com/s1341/nixpkgs/archive/android_prebuilt_working.tar.gz";
   pkgs = import tar {};
   android-i686 = import tar {
     crossSystem = {
       config = "i686-unknown-linux-android";
       rustc.config = "i686-linux-android";
       sdkVer = "29";
       ndkVer = "21";
       useAndroidPrebuilt = true;
     };
     config = {
       packageOverrides = this:
       let isAndroid = this.hostPlatform.isAndroid;
       in {
         freetype = this.freetype.overrideAttrs (oldAttrs:
         this.lib.optionalAttrs isAndroid {
           nativeBuildInputs = [];
           postInstall = "";
         });
       };
     };
   };

   test = android-i686.stdenv.mkDerivation {
     name = "test";
     src = ./.;
     buildInputs = [ android-i686.freetype ];
     buildPhase = ''
       find ${android-i686.freetype.out}
     '';
     installPhase = "mkdir -p $out";
   };
 }
```

The target needs only the libs, so there's no need to `glib.flattenInclude` or install any wrappers. flattenInclude causes host/target bash to be compiled. While makeWrapper and pkg-config will cause host/target pkg-config to be compiled as well. Nix probably does the latter to direct correct arch packages correctly, but in my case I don't need this.
