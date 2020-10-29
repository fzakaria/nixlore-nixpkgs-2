From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Convert remaining python2 applications over to python3
Date: Thu, 29 Oct 2020 10:57:32 +0000
Message-ID: <101964.c718653124@nixpkgs.nixlore.dev>
In-Reply-To: <101964@nixpkgs.nixlore.dev>
References: <101964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101964#issuecomment-718653124
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are those in this list? Do they have a python2 variant?

I assume those are mostly cases of Python 3 packages that depend on some non-Python package that in turn depends on some Python 2 package (e.g. `python3Packages.aria2p` -> `aria2` -> ... -> `python27Packages.cryptography`).

The following can help to navigate the dependency trees more efficiently (`/` to search for the Python 2 cryptography and then `h` to navigate up in the dependency tree):
```console
$ nix-tree $(nix-instantiate -A python3Packages.aria2p)
```

---

Should I try to write a script (or does someone already know/have one) to ping the maintainers of the affected packages?
