From: "djanatyn" <djanatyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flatbuffers: init at 1.12.0
Date: Thu, 12 Nov 2020 14:29:31 +0000
Message-ID: <103554.c726112424@nixpkgs.nixlore.dev>
In-Reply-To: <103554@nixpkgs.nixlore.dev>
References: <103554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103554#issuecomment-726112424
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to successfully load this package, LGTM:
```
❯ nix repl
Welcome to Nix version 2.3.8. Type :? for help.

nix-repl> :l
Added 12691 variables.

nix-repl> :b pkgs.python37Packages.flatbuffers
[1 built, 13 copied (70.0 MiB), 12.8 MiB DL]

this derivation produced the following outputs:
  out -> /nix/store/9fmi2pigmakf0dnd2jq2lr3c0zscyiz5-python3.7-flatbuffers-1.12.0

nix-repl> :u pkgs.python38.withPackages(ps: with ps; [ python38Packages.flatbuffers ])
these derivations will be built:
  /nix/store/41wwylbsz2wgnkq1mz3yyjcbprmh7jy5-python3.8-flatbuffers-1.12.0.drv
  /nix/store/kip938br5c83scb34kf8hywh8zr25xyb-python3-3.8.6-env.drv
building '/nix/store/41wwylbsz2wgnkq1mz3yyjcbprmh7jy5-python3.8-flatbuffers-1.12.0.drv'...
...
OK
Finished executing setuptoolsCheckPhase
building '/nix/store/kip938br5c83scb34kf8hywh8zr25xyb-python3-3.8.6-env.drv'...
created 217 symlinks in user environment

[nix-shell:~/repos/nixpkgs]$ python
Python 3.8.6 (default, Sep 23 2020, 13:54:27)
[GCC 9.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import flatbuffers
>>> dir(flatbuffers)
['Builder', 'Table', '__builtins__', '__cached__', '__doc__', '__file__', '__loader__', '__name__', '__package__', '__path__', '__spec__', 'builder', 'compat', 'compat_range', 'encode', 'number_types', 'packer', 'table', 'util']
>>> exit()
```

I'm curious if it's possible to pass in `flatbuffers` (instead of `pkgs`) without running into infinite recursion issues referencing it? I spent some time exploring what that might look like, but never got a successful build.
