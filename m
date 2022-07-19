From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia-bin is broken
Date: Tue, 19 Jul 2022 09:49:17 +0000
Message-ID: <181960.c1188843033@nixpkgs.nixlore.dev>
In-Reply-To: <181960@nixpkgs.nixlore.dev>
References: <181960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181960#issuecomment-1188843033
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue 19 Jul 2022, Stephan Sahm wrote:
> 
> Just to add, I myself am now living with the fix found here https://discourse.nixos.org/t/making-lib64-ld-linux-x86-64-so-2-available/19679 of just linking `/lib64/ld-linux-x86-64.so.2` within my `configuration.nix`
> ```nix
> system.activationScripts.ldso = lib.stringAfter [ "usrbinenv" ] ''
>     mkdir -m 0755 -p /lib64
>     ln -sfn ${pkgs.glibc.out}/lib64/ld-linux-x86-64.so.2 /lib64/ld-linux-x86-64.so.2.tmp
>     mv -f /lib64/ld-linux-x86-64.so.2.tmp /lib64/ld-linux-x86-64.so.2 # atomically replace
>   '';
> ```
> This worked immediately for my case and seems to solve many more problems as well.

Sure, just beware that the “fix” is impure; so it is very much a hack. However, if it works it works until a pure and proper solution can be implemented.
