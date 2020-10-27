From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: build with upstream llvm & PGO
Date: Tue, 27 Oct 2020 19:20:42 +0000
Message-ID: <101786.rc512963432@nixpkgs.nixlore.dev>
In-Reply-To: <101786.patch.1beefa32e7cf@nixpkgs.nixlore.dev>
References: <101786@nixpkgs.nixlore.dev> <101786.patch.1beefa32e7cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101786#discussion_r512963432
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/update.py b/pkgs/applications/networking/browsers/chromium/update.py
> @@ -6,15 +6,20 @@
> [...]
>  import sys
>  
> +from base64 import b64decode
>  from codecs import iterdecode
>  from collections import OrderedDict
>  from os.path import abspath, dirname
> -from urllib.request import urlopen
> +from requests import get

Do we really need to switch to `requests` here (for the `.text` below)? It's not part of the Python standard library so at least we'd have to specify it as a dependency (2nd line, if necessary).
