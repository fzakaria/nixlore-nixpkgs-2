From: "widlarizer" <widlarizer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lief` python package cannot be imported
Date: Wed, 22 Nov 2023 09:57:52 +0000
Message-ID: <208779.c1822448644@nixpkgs.nixlore.dev>
In-Reply-To: <208779@nixpkgs.nixlore.dev>
References: <208779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208779#issuecomment-1822448644
X-GitHub-Login: widlarizer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this workaround nix shell to use requirements.txt, but it's broken since an upgrade because of `libstdc++.so.6: cannot open shared object file: No such file or directory`
```nix
{ pkgs ? import <nixpkgs> {} }:
  pkgs.mkShell rec {
  venvDir = "./.venv";
  buildInputs = [
    pkgs.python3Packages.python
    pkgs.python3Packages.venvShellHook
 ];
  postVenvCreation = ''
    unset SOURCE_DATE_EPOCH
    pip install -r requirements.txt
  '';

  postShellHook = ''
    unset SOURCE_DATE_EPOCH
    source ./env
  '';
}
```
and then `lief` in `requirements.txt`
