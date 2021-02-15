From: "anton-dessiatov" <anton-dessiatov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QEmu: virtiofsd prone to be garbage collected.
Date: Mon, 15 Feb 2021 15:05:28 +0000
Message-ID: <113172.c779279531@nixpkgs.nixlore.dev>
In-Reply-To: <113172@nixpkgs.nixlore.dev>
References: <113172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113172#issuecomment-779279531
X-GitHub-Login: anton-dessiatov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not perfect, but adding the following snippet to `configuration.nix` does the trick for me.
```nix
  environment.systemPackages = [
    (pkgs.stdenv.mkDerivation {
      name = "virtiofsd-link";
      buildCommand = ''
        mkdir -p $out/bin
        ln -s ${pkgs.qemu}/libexec/virtiofsd $out/bin/
      '';
    })
  ];
```
I have the following line in my virtual machine XML to make use of it:
```
<binary path='/run/current-system/sw/bin/virtiofsd' xattr='on'>
```
