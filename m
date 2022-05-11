From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reorg Nixpkgs --- rip off bandaid approach
Date: Wed, 11 May 2022 17:16:45 +0000
Message-ID: <172008.c1124035928@nixpkgs.nixlore.dev>
In-Reply-To: <172008@nixpkgs.nixlore.dev>
References: <172008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172008#issuecomment-1124035928
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An important thing to consider is improving how e.g. python packaging works, because it is really hard to "just" add a new python package in an overlay, because it must be overridden for each python version, instead of having e.g. a python fixpoint extender, like:
```nix
final: prev: {
  python-all-pkgs = python-fix: python-interp: (prev.pyrthon-all-pkgs python-fix python-interp) // {
    my-awesome-package = python-interp.mkPythonModule /* etc */;
  };
}
```
