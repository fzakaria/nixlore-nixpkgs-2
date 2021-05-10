From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qemu: vmnet networking needs elevated permissions on darwin
Date: Mon, 10 May 2021 07:48:09 +0000
Message-ID: <121903.c836315774@nixpkgs.nixlore.dev>
In-Reply-To: <121903@nixpkgs.nixlore.dev>
References: <121903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121903#issuecomment-836315774
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have worked around this issue locally by adding this substitution to `preConfigure`:
```Bash
    substituteInPlace meson.build \
      --replace 'if exe_sign' 'if false'
```
You can test this workaround with an overlay:
```
nix-shell -p '(import <nixpkgs> { overlays = [ (self: super: { qemu = super.qemu.overrideAttrs (attrs: { preConfigure = attrs.preConfigure + "substituteInPlace meson.build --replace \'if exe_sign\' \'if false\'"; }); }) ]; }).qemu'
```
I do not know whether there is an official strategy for dealing with code signing on Darwin, which should inform a proper fix. Especially on Darwin/ARM signing seems to be an increasing necessity.
