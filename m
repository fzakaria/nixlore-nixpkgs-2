From: "dbusan" <dbusan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnuradio 3.8 installation not detecting other installed gr-packages
Date: Sun, 26 Sep 2021 00:22:49 +0000
Message-ID: <139334.c927203061@nixpkgs.nixlore.dev>
In-Reply-To: <139334@nixpkgs.nixlore.dev>
References: <139334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139334#issuecomment-927203061
X-GitHub-Login: dbusan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @Artturin

Attempting to run
```
nix-env -f'<nixpkgs>' -E 'gnuradio3_8.override { extraPackages = [ gnuradio3_8.pkgs.limesdr ]; }'
```on its own results in a ```no operation specified``` error.
```@console
dbusan@ubuntu:~$ nix-env -f'<nixpkgs>' -E 'gnuradio3_8.override { extraPackages = [ gnuradio3_8.pkgs.limesdr ]; }'
error: no operation specified
```
Running:
```
nix-env -f'<nixpkgs>' -E 'gnuradio3_8.override { extraPackages = [ gnuradio3_8.pkgs.limesdr ]; }' -iA nixpkgs.gnuradio3_8 nixpkgs.gnuradio3_8.pkgs.limesdr
```
Results in a error about the override attribute.
```@console
dbusan@ubuntu:~$ nix-env -f'<nixpkgs>' -E 'gnuradio3_8.override { extraPackages = [ gnuradio3_8.pkgs.limesdr ]; }' -iA nixpkgs.gnuradio3_8 nixpkgs.gnuradio3_8.pkgs.limesdr
error: attribute 'override { extraPackages = [ gnuradio3_8' in selection path 'gnuradio3_8.override { extraPackages = [ gnuradio3_8.pkgs.limesdr ]; }' not found
Try 'nix-env --help' for more information.
```
