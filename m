From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python-updates - major updates - 2023-09-15 (python3: 3.10 -> 3.11)
Date: Wed, 25 Oct 2023 15:19:35 +0000
Message-ID: <251878.c1779519851@nixpkgs.nixlore.dev>
In-Reply-To: <251878@nixpkgs.nixlore.dev>
References: <251878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251878#issuecomment-1779519851
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git bisect` says commit d77e13848dd63155aab17d87a3d2c53deb935614 `python3: 3.10 -> 3.11` somehow managed to break `displaycal` which looks like a missing dependency:

```
$ nix build --no-link -f. displaycal
error: builder for '/nix/store/xrdbz5p7986jn2yqcx9zfs04v55rxjj6-displaycal-3.9.10.drv' failed with exit code 1;
       last 10 log lines:
       >     object.__getattribute__(self, "init")()
       >   File "/build/DisplayCAL-3.9.10/DisplayCAL/defaultpaths.py", line 380, in init
       >     XDG.set_translation(self)
       >   File "/build/DisplayCAL-3.9.10/DisplayCAL/defaultpaths.py", line 238, in set_translation
       >     obj.translation = gettext.translation(
       >                       ^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/ffll6glz3gwx342z0ch8wx30p5cnqz1z-python3-3.11.5/lib/python3.11/gettext.py", line 520, in translation
       >     raise FileNotFoundError(ENOENT,
       > FileNotFoundError: [Errno 2] No translation file found for domain: 'xdg-user-dirs'
       > /nix/store/bbxdw4rgwwl3gnajri82yidr1nlsfskf-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/xrdbz5p7986jn2yqcx9zfs04v55rxjj6-displaycal-3.9.10.drv'.
```
