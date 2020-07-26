From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Enable Qtile tests
Date: Sun, 26 Jul 2020 20:34:21 +0000
Message-ID: <93837.c664036817@nixpkgs.nixlore.dev>
In-Reply-To: <93837@nixpkgs.nixlore.dev>
References: <93837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93837#issuecomment-664036817
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the svg errors are due to env vars being lost somewhere again;
```
$ GDK_PIXBUF_MODULE_FILE= python
Python 3.7.4 (default, Jul  8 2019, 18:31:06) 
[GCC 7.4.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import cairocffi.pixbuf as p
>>> p.decode_to_pixbuf(open("wat.svg", "rb").read())

(process:27392): GdkPixbuf-WARNING **: 22:28:18.267: Cannot open pixbuf loader module file '': No such file or directory

This likely means that your installation is broken.
Try running the command
  gdk-pixbuf-query-loaders > 
to make things work again for the time being.
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/lyza33w1nam3y3h6qp8qm3habj3f6jbi-python3-3.7.4-env/lib/python3.7/site-packages/cairocffi/pixbuf.py", line 91, in decode_to_pixbuf
    handle_g_error(error, gdk_pixbuf.gdk_pixbuf_loader_close(loader, error))
  File "/nix/store/lyza33w1nam3y3h6qp8qm3habj3f6jbi-python3-3.7.4-env/lib/python3.7/site-packages/cairocffi/pixbuf.py", line 55, in handle_g_error
    raise ImageLoadingError(message)
cairocffi.pixbuf.ImageLoadingError: Pixbuf error: Unrecognized image file format
>>> 



$ python
Python 3.7.4 (default, Jul  8 2019, 18:31:06) 
[GCC 7.4.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import cairocffi.pixbuf as p
>>> p.decode_to_pixbuf(open("wat.svg", "rb").read())
(<cairocffi.pixbuf.Pixbuf object at 0x7f31ca4d7510>, 'svg')
>>> 

```
