From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sagemath derivation fails
Date: Wed, 21 Oct 2020 23:28:02 +0000
Message-ID: <101268.c713974727@nixpkgs.nixlore.dev>
In-Reply-To: <101268@nixpkgs.nixlore.dev>
References: <101268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101268#issuecomment-713974727
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, @jfaure!
I have no idea what environment you use, but you might get a working SageMath by saving the following code as `shell.nix`:
```nix
{ pkgs ? import (fetchTarball
  "https://github.com/NixOS/nixpkgs/archive/9480bae337095fd24f61380bce3174fdfe926a00.tar.gz") {}
}:
pkgs.mkShell {
  buildInputs = [ pkgs.sage ];
}
```
and running `nix-shell`.

The build failure you described was fixed in https://github.com/NixOS/nixpkgs/pull/101046 but building `sage` itself is not yet recovered. Currently, some devs including myself have been trying to update SageMath to a newer version.
