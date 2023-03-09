From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: 11.2.0 -> 11.3.0
Date: Thu, 09 Mar 2023 05:46:30 +0000
Message-ID: <220175.c1461324235@nixpkgs.nixlore.dev>
In-Reply-To: <220175@nixpkgs.nixlore.dev>
References: <220175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220175#issuecomment-1461324235
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this compilation error while building the PR:

```
error: builder for '/nix/store/80hxh6z7s6yrc2ckdhh4i3ryzi8jn7yr-pdfmixtool-1.1.drv' failed with exit code 2;
       last 10 log lines:
       >       |                           ^~~~~~~~~~~
       > /nix/store/aiaq7wyr90hba0fdy6zcm22s6zp37cjg-qpdf-11.3.0/include/qpdf/QPDFWriter.hh:559:30: error: 'std::string_view' has not been declared
       >   559 |     void writeStringQDF(std::string_view str);
       >       |                              ^~~~~~~~~~~
       > /nix/store/aiaq7wyr90hba0fdy6zcm22s6zp37cjg-qpdf-11.3.0/include/qpdf/QPDFWriter.hh:560:32: error: 'std::string_view' has not been declared
       >   560 |     void writeStringNoQDF(std::string_view str);
       >       |                                ^~~~~~~~~~~
       > make[2]: *** [CMakeFiles/pdfmixtool.dir/build.make:319: CMakeFiles/pdfmixtool.dir/src/mainwindow.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:84: CMakeFiles/pdfmixtool.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/80hxh6z7s6yrc2ckdhh4i3ryzi8jn7yr-pdfmixtool-1.1.drv'.
```
