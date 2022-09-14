From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.0-47 -> 7.1.0-48
Date: Wed, 14 Sep 2022 14:12:44 +0000
Message-ID: <190986.c1246827327@nixpkgs.nixlore.dev>
In-Reply-To: <190986@nixpkgs.nixlore.dev>
References: <190986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190986#issuecomment-1246827327
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke tests in `img2pdf`: (log from https://github.com/NixOS/nixpkgs/pull/191064, but similar in master) https://paste.rs/1sr

```
(...)
python3.9-img2pdf> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.9-img2pdf> src/img2pdf_test.py:372: in compare_ghostscript
python3.9-img2pdf>     compare(str(img), str(tmpdir / "gs-1.") + ext, exact, icc, False)
python3.9-img2pdf> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.9-img2pdf> im1 = '/build/pytest-of-nixbld/pytest-0/tiff_cmyk80/in.tiff'
python3.9-img2pdf> im2 = '/build/pytest-of-nixbld/pytest-0/tiff_cmyk82/gs-1.tiff', exact = False
python3.9-img2pdf> icc = False, cmyk = False
python3.9-img2pdf>     def compare(im1, im2, exact, icc, cmyk):
python3.9-img2pdf>         if exact:
python3.9-img2pdf>             if cmyk:
python3.9-img2pdf>                 raise Exception("cmyk cannot be exact")
python3.9-img2pdf>             elif icc:
python3.9-img2pdf>                 raise Exception("icc cannot be exact")
python3.9-img2pdf>             else:
python3.9-img2pdf>                 subprocess.check_call(
python3.9-img2pdf>                     COMPARE
python3.9-img2pdf>                     + [
python3.9-img2pdf>                         "-metric",
python3.9-img2pdf>                         "AE",
python3.9-img2pdf>                         im1,
python3.9-img2pdf>                         im2,
python3.9-img2pdf>                         "null:",
python3.9-img2pdf>                     ]
python3.9-img2pdf>                 )
python3.9-img2pdf>         else:
python3.9-img2pdf>             iccargs = []
python3.9-img2pdf>             if icc:
python3.9-img2pdf>                 if ICC_PROFILE is None:
python3.9-img2pdf>                     pytest.skip("Could not locate an ICC profile")
python3.9-img2pdf>                 iccargs = ["-profile", ICC_PROFILE]
python3.9-img2pdf>             psnr = subprocess.run(
python3.9-img2pdf>                 COMPARE
python3.9-img2pdf>                 + iccargs
python3.9-img2pdf>                 + [
python3.9-img2pdf>                     "-metric",
python3.9-img2pdf>                     "PSNR",
python3.9-img2pdf>                     im1,
python3.9-img2pdf>                     im2,
python3.9-img2pdf>                     "null:",
python3.9-img2pdf>                 ],
python3.9-img2pdf>                 check=False,
python3.9-img2pdf>                 stderr=subprocess.PIPE,
python3.9-img2pdf>             ).stderr
python3.9-img2pdf>             assert psnr != b"0"
python3.9-img2pdf> >           psnr = float(psnr.strip(b"0"))
python3.9-img2pdf> E           ValueError: could not convert string to float: b' (0)'
python3.9-img2pdf> src/img2pdf_test.py:348: ValueError
(...)
```
