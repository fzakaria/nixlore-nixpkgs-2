From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dockerTools: add streaming image support, improve speed and reduce IO
Date: Fri, 19 Jun 2020 08:21:46 +0000
Message-ID: <91084.rc442703638@nixpkgs.nixlore.dev>
In-Reply-To: <91084.patch.fa8f2bf34f3f@nixpkgs.nixlore.dev>
References: <91084@nixpkgs.nixlore.dev> <91084.patch.fa8f2bf34f3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91084#discussion_r442703638
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/stream_layered_image.py b/pkgs/build-support/docker/stream_layered_image.py
> @@ -0,0 +1,250 @@
> [...]
> +import itertools
> +import threading
> +from datetime import datetime
> +from collections import namedtuple
> +
> +
> +# Adds the given store paths to as a tar to the given writable stream.
> +def archive_paths_to(obj, paths, mtime, add_nix, filter=None):

WDYT about adding docstrings to all Python methods?

```python
def archive_paths_to(obj, paths, mtime, add_nix, filter=None):
    """
    Adds the given store paths something something tar file something stream

    obj: something
    paths: something
    add_nix: something
    filter: something
    """
```

the whole thing isn't super obvious to grasp (for me anyway) so i'd appreciate that ;)

```
