From: "millerjason" <millerjason@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macvim: disable broken interpreters
Date: Mon, 26 Jun 2023 23:48:25 +0000
Message-ID: <239842.c1608475648@nixpkgs.nixlore.dev>
In-Reply-To: <239842@nixpkgs.nixlore.dev>
References: <239842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239842#issuecomment-1608475648
X-GitHub-Login: millerjason
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would probably be better to just update the derivation to version 9. I can't contribute PRs for now due to work restrictions, but locally I've been maintaining an updated version of macvim that's currently set to 9.0.472 and everything works fine.

I unfortunately still see this exact issue in 9.0 against `master`:
```
checking for perl... /nix/store/mbpzlzp2b291yqwybvsjfv5hdg0c6vd6-perl-5.36.0/bin/perl
checking Perl version... OK
checking if compile and link flags for Perl are sane... no: PERL DISABLED
configure: error: could not configure perl
error: builder for '/nix/store/g5dpdzw4db25pvwsy2n8rfwvkll56f84-macvim-9.0.1276.drv' failed with exit code 1;
       last 10 log lines:
       > checking Lua version of LuaJIT... 5.1
       > checking if lua.h can be found in /nix/store/ywn4i1sb3jg2716vsx517g4f0fnn1z0x-luajit-2.1.0-2022-10-04/include/luajit-2.1... yes
       > checking if libluajit*.dylib* can be found in /nix/store/ywn4i1sb3jg2716vsx517g4f0fnn1z0x-luajit-2.1.0-2022-10-04... yes
       > checking libluajit*.dylib* (arm64)... <none>
       > checking --enable-mzschemeinterp argument... no
       > checking --enable-perlinterp argument... dynamic
       > checking for perl... /nix/store/mbpzlzp2b291yqwybvsjfv5hdg0c6vd6-perl-5.36.0/bin/perl
       > checking Perl version... OK
       > checking if compile and link flags for Perl are sane... no: PERL DISABLED
       > configure: error: could not configure perl
       For full logs, run 'nix-store -l /nix/store/g5dpdzw4db25pvwsy2n8rfwvkll56f84-macvim-9.0.1276.drv'.
```
As best I can tell, the upgrade is orthogonal although certainly happy if someone wants to PR a working upgraded version.
