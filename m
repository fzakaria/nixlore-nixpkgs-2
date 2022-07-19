From: "schlichtanders" <schlichtanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia-bin is broken
Date: Tue, 19 Jul 2022 09:43:58 +0000
Message-ID: <181960.c1188837719@nixpkgs.nixlore.dev>
In-Reply-To: <181960@nixpkgs.nixlore.dev>
References: <181960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181960#issuecomment-1188837719
X-GitHub-Login: schlichtanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to add, I myself am now living with the fix found here https://discourse.nixos.org/t/making-lib64-ld-linux-x86-64-so-2-available/19679 of just linking `/lib64/ld-linux-x86-64.so.2` within my `configuration.nix`
```nix
system.activationScripts.ldso = lib.stringAfter [ "usrbinenv" ] ''
    mkdir -m 0755 -p /lib64
    ln -sfn ${pkgs.glibc.out}/lib64/ld-linux-x86-64.so.2 /lib64/ld-linux-x86-64.so.2.tmp
    mv -f /lib64/ld-linux-x86-64.so.2.tmp /lib64/ld-linux-x86-64.so.2 # atomically replace
  '';
```
This worked immediately for my case and seems to solve many more problems as well.
