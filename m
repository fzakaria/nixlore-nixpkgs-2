From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python develop mode broken
Date: Wed, 03 Mar 2021 17:11:53 +0000
Message-ID: <110862.c789897657@nixpkgs.nixlore.dev>
In-Reply-To: <110862@nixpkgs.nixlore.dev>
References: <110862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110862#issuecomment-789897657
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One workaround is to add the following to `shell.nix`:
```
postShellHook = ''
  export PYTHONPATH=$(pwd):$PYTHONPATH
'';
```
So, `shell.nix` becomes:
```
with import <nixpkgs> {};
with python38Packages;

buildPythonPackage rec {
  name = "foobar";
  src = ./.;
  postShellHook = ''
    export PYTHONPATH=$(pwd):$PYTHONPATH
  '';
}
```
