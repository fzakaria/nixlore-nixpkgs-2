From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxPython: 4.1.0 -> 4.1.1
Date: Tue, 24 Aug 2021 22:54:48 +0000
Message-ID: <135607.c905029031@nixpkgs.nixlore.dev>
In-Reply-To: <135607@nixpkgs.nixlore.dev>
References: <135607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135607#issuecomment-905029031
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak the only problem with wxPython 4.1.1 is that it doesn't compile with wxWidgets from the system. wxPython only compiles if used the wxWidgets included in the wxPython source code. To do that, you just need to remove `--use_syswx` from buildPhase:

```nix
  buildPhase = ''
    ${python.interpreter} build.py -v dox etg --nodoc build_py
  '';
```
