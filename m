From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pngout:_20150319_=E2=86=92_20200115?=
Date: Sun, 07 Nov 2021 02:58:13 +0000
Message-ID: <144958.rc744194338@nixpkgs.nixlore.dev>
In-Reply-To: <144958.patch.4dcf909d0437@nixpkgs.nixlore.dev>
References: <144958@nixpkgs.nixlore.dev> <144958.patch.4dcf909d0437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144958#discussion_r744194338
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pngout/default.nix b/pkgs/tools/graphics/pngout/default.nix
> @@ -1,34 +1,49 @@
> [...]
> +    cp ${platform.folder}/pngout $out/bin
> +  '' + lib.optionalString stdenv.isLinux ''
> +    patchelf --set-interpreter ${stdenv.glibc.out}/lib/${platform.ld-linux} $out/bin/pngout
>    '';
>  
>    meta = {
>      description = "A tool that aggressively optimizes the sizes of PNG images";
>      license = lib.licenses.unfree;

Looking at the license on website:

```
I have gotten a lot of requests about bundling the command line executables, or releasing the source code to KZIP and PNGOUT. This is my license (updated 01/16/2021):

    The command line versions of PNGOUT.EXE and KZIP.EXE are free for use, as are the Mac and Linux ports.
    You may use PNGOUT- or KZIP-compressed content for non-commercial or commercial purposes.
    Redistributing, repackaging, or reusing the PNGOUT or KZIP executable is permitted for non-commercial projects that are distributed freely.
    For commercial requests (such as bundling with a commercial product), please write to my business partner, David Blake.
    When bundling, my credit (both my name and website) must be clearly displayed in some reasonable fashion that can be seen by an average user. 
```

It seems that we could change this to `licenses.unfreeRedistributable` instead so we could have hydra caches off it.
