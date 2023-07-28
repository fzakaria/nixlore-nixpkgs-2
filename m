From: "sefodopo" <sefodopo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: resolving payload request error
Date: Fri, 28 Jul 2023 19:44:24 +0000
Message-ID: <242751.c1656233305@nixpkgs.nixlore.dev>
In-Reply-To: <242751@nixpkgs.nixlore.dev>
References: <242751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242751#issuecomment-1656233305
X-GitHub-Login: sefodopo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I got:
>
> ```
> error: hash mismatch in fixed-output derivation '/nix/store/khwq8hl898id8j791blidj053nf1p031-davinci-resolve-src.zip.drv':
>          specified: sha256-yUKT1x5LrzdGLDZjZDeTvNgRAzeR+rn18AGY5Mn+5As=
>             got:    sha256-u9SD814h/ULy0vXxChZUnko2xZdFCelR9u7UImV6MYo=
> ```
I can confirm I get the same thing. However, when I change the hash to match the new hash I get the following:
```
error: builder for '/nix/store/xwcz8jyfw0bbb6mbnghcqdjjv596r67g-davinci-resolve-18.1.4.drv' failed with exit code 1;
       last 10 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/blcsw906jgisnksdpa5299a55s3agzka-davinci-resolve-src.zip
       > [/nix/store/blcsw906jgisnksdpa5299a55s3agzka-davinci-resolve-src.zip]
       >   End-of-central-directory signature not found.  Either this file is not
       >   a zipfile, or it constitutes one disk of a multi-part archive.  In the
       >   latter case the central directory and zipfile comment will be found on
       >   the last disk(s) of this archive.
       > unzip:  cannot find zipfile directory in one of /nix/store/blcsw906jgisnksdpa5299a55s3agzka-davinci-resolve-src.zip or
       >         /nix/store/blcsw906jgisnksdpa5299a55s3agzka-davinci-resolve-src.zip.zip, and cannot find /nix/store/blcsw906jgisnksdpa5299a55s3agzka-davinci-resolve-src.zip.ZIP, period.
       > do not know how to unpack source archive /nix/store/blcsw906jgisnksdpa5299a55s3agzka-davinci-resolve-src.zip
       For full logs, run 'nix log /nix/store/xwcz8jyfw0bbb6mbnghcqdjjv596r67g-davinci-resolve-18.1.4.drv'.
error: 1 dependencies of derivation '/nix/store/nizsx4zicz8ph7kds33kz4n2mnhjibd9-davinci-resolve-usr-target.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xc5s44xpwwa3hyfwf261j8h5ma4frpj0-davinci-wrapper.drv' failed to build
error: 1 dependencies of derivation '/nix/store/smn690w10mlkhmshil761xk6gfv1fbx4-davinci-resolve-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qb9sx94480lf5nrg73j1zvi1s6831dan-davinci-resolve-bwrap.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wkai5aa4sw6wjw1qykskv6g9fkk0gd5s-davinci-resolve.drv' failed to build
```
Digging deeper, I find that the zip file in question is not a zip file, but instead a html forbidden page:
```html
<html>
<head><title>403 Forbidden</title></head>
<body>
<center><h1>403 Forbidden</h1></center>
<hr><center>cloudflare</center>
</body>
</html>
<!-- a padding to disable MSIE and Chrome friendly error page -->
<!-- a padding to disable MSIE and Chrome friendly error page -->
<!-- a padding to disable MSIE and Chrome friendly error page -->
<!-- a padding to disable MSIE and Chrome friendly error page -->
<!-- a padding to disable MSIE and Chrome friendly error page -->
<!-- a padding to disable MSIE and Chrome friendly error page -->
```
So it would appear that cloudflare is blocking the request somehow.
