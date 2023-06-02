From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] master_me: init at 1.2.0
Date: Fri, 02 Jun 2023 09:17:32 +0000
Message-ID: <226373.rc1214132349@nixpkgs.nixlore.dev>
In-Reply-To: <226373.patch.060a39096f18@nixpkgs.nixlore.dev>
References: <226373@nixpkgs.nixlore.dev> <226373.patch.060a39096f18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226373#discussion_r1214132349
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/master_me/default.nix b/pkgs/applications/audio/master_me/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  makeFlags = [ "PREFIX=${placeholder "out"}" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/trummerschlunk/master_me";
> +    description =
> +      "automatic mastering plugin for live streaming, podcasts and internet radio";
> +    maintainers = with maintainers; [ magnetophon ];
> +    platforms = platforms.all;

```suggestion
    platforms = platforms.all;
    broken = stdenv.isDarwin; # error: no type or protocol named 'NSPasteboardType'
```
```
Compiling src/pugl.mm (OpenGL variant)
In file included from src/pugl.mm:149:
src/pugl-upstream/src/mac.m:1582:17: error: no type or protocol named 'NSPasteboardType'
  const NSArray<NSPasteboardType>* const types = [pasteboard types];
                ^
src/pugl-upstream/src/mac.m:1605:17: error: no type or protocol named 'NSPasteboardType'
  const NSArray<NSPasteboardType>* const types = [pasteboard types];
                ^
src/pugl-upstream/src/mac.m:1634:17: error: no type or protocol named 'NSPasteboardType'
  const NSArray<NSPasteboardType>* const types = [pasteboard types];
                ^
3 errors generated.
make[1]: *** [Makefile:230: ../build/dgl/pugl.mm.opengl.o] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-master_me-1.2.0.drv-0/source/dpf/dgl'
make: *** [Makefile:97: dgl] Error 2
error: builder for '/nix/store/3mqvkqsg4bq65432qsmr5bxychmcskfn-master_me-1.2.0.drv' failed with exit code 2;
```
