From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sile: Drop broken flag on Darwin
Date: Sun, 04 Sep 2022 00:51:08 +0000
Message-ID: <189582.c1236225204@nixpkgs.nixlore.dev>
In-Reply-To: <189582@nixpkgs.nixlore.dev>
References: <189582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189582#issuecomment-1236225204
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libtexpdf`'s install name is the problem. The install name is a path that's embedded into the dylib that tells applications/libraries that link against it where to find it. Here is a snippet of the verbose build log:

```
libtool: link: clang -dynamiclib  -o .libs/libtexpdf.0.dylib  .libs/libtexpdf_la-agl.o .libs/libtexpdf_la-bmpimage.o .libs/libtexpdf_la-cff.o .libs/libtexpdf_la-cff_dict.o .libs/libtexpdf_la-cid.o .libs/libtexpdf_la-cidtype0.o .libs/libtexpdf_la-cidtype2.o .libs/libtexpdf_la-cmap.o .libs/libtexpdf_la-cmap_read.o .libs/libtexpdf_la-cmap_write.o .libs/libtexpdf_la-cs_type2.o .libs/libtexpdf_la-dpxcrypt.o .libs/libtexpdf_la-dpxfile.o .libs/libtexpdf_la-dpxutil.o .libs/libtexpdf_la-epdf.o .libs/libtexpdf_la-error.o .libs/libtexpdf_la-fontmap.o .libs/libtexpdf_la-jp2image.o .libs/libtexpdf_la-jpegimage.o .libs/libtexpdf_la-mem.o .libs/libtexpdf_la-mfileio.o .libs/libtexpdf_la-numbers.o .libs/libtexpdf_la-otl_conf.o .libs/libtexpdf_la-otl_opt.o .libs/libtexpdf_la-pdfcolor.o .libs/libtexpdf_la-pdfdev.o .libs/libtexpdf_la-pdfdoc.o .libs/libtexpdf_la-pdfdraw.o .libs/libtexpdf_la-pdfencrypt.o .libs/libtexpdf_la-pdfencoding.o .libs/libtexpdf_la-pdffont.o .libs/libtexpdf_la-pdfnames.o .libs/libtexpdf_la-pdfobj.o .libs/libtexpdf_la-pdfparse.o .libs/libtexpdf_la-pdfresource.o .libs/libtexpdf_la-pdfximage.o .libs/libtexpdf_la-pngimage.o .libs/libtexpdf_la-pst.o .libs/libtexpdf_la-pst_obj.o .libs/libtexpdf_la-sfnt.o .libs/libtexpdf_la-subfont.o .libs/libtexpdf_la-t1_char.o .libs/libtexpdf_la-t1_load.o .libs/libtexpdf_la-truetype.o .libs/libtexpdf_la-tt_aux.o .libs/libtexpdf_la-tt_cmap.o .libs/libtexpdf_la-tt_glyf.o .libs/libtexpdf_la-tt_gsub.o .libs/libtexpdf_la-tt_post.o .libs/libtexpdf_la-tt_table.o .libs/libtexpdf_la-type0.o .libs/libtexpdf_la-type1.o .libs/libtexpdf_la-type1c.o .libs/libtexpdf_la-unicode.o .libs/libtexpdf_la-pkfont.o .libs/libtexpdf_la-tfm.o   -L/nix/store/6hbz6qkc1cxm6h85fb6xw9f299wgza8d-zlib-1.2.12/lib -L/nix/store/p938mndmmkkk48nigcbg9lyi86m1gf7a-libpng-apng-1.6.37/lib -lz /nix/store/p938mndmmkkk48nigcbg9lyi86m1gf7a-libpng-apng-1.6.37/lib/libpng16.dylib  -g -O2   -install_name  /nix/store/v8qsi43j0a0crk8k2h33mszmay3rhm0x-sile-0.14.1/lib/libtexpdf.0.dylib -compatibility_version 1 -current_version 1.0 -Wl,-single_module -Wl,-exported_symbols_list,.libs/libtexpdf-symbols.expsym
```

This has `-install_name  /nix/store/v8qsi43j0a0crk8k2h33mszmay3rhm0x-sile-0.14.1/lib/libtexpdf.0.dylib`, so when `justenoughlibtexpdf.so` links against `libtexpdf.0.dylib` it gets told that it should expect the library at this path. Because `checkPhase` runs before `installPhase` however, the dynamic loader tries to look up the library at a path that doesn't exist, so the load errors out.

---

The usual workaround is to move the testing to the `installCheckPhase`, which runs after `installPhase` has put the library in question in its final location.

```nix
doInstallCheck = stdenv.buildPlatform == stdenv.hostPlatform;
installCheckTarget = "check";
```

But there is this hack here that deletes everything in the build directory after installation, so that won't work as-is.

https://github.com/NixOS/nixpkgs/blob/2da64a81275b68fdad38af669afeda43d401e94b/pkgs/tools/typesetting/sile/default.nix#L103-L104

---

Another option would be to patch the reference to the pre-installation path.

```nix
preCheck = ''
  # libtexpdf.0.dylib has its final path as install name, patch it to the pre-installation path for tests
  install_name_tool -change $out/lib/libtexpdf.0.dylib $PWD/libtexpdf/.libs/libtexpdf.0.dylib src/.libs/justenoughlibtexpdf.so
'';
```

With that the test succeeds, but it throws the Makefile in a loop of infinitely forking and copying libraries from src/.libs to the pwd…
