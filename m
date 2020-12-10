From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Thu, 10 Dec 2020 18:21:27 +0000
Message-ID: <106321.c742704507@nixpkgs.nixlore.dev>
In-Reply-To: <106321@nixpkgs.nixlore.dev>
References: <106321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106321#issuecomment-742704507
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tracker now seems to have an error during installation phase https://hydra.nixos.org/build/132506698. Wrong target directory?
```
Traceback (most recent call last):
  File "/nix/store/n9vj7i7armczjs1x7qzyqhfhzfidrv62-meson-0.56.0/lib/python3.8/site-packages/mesonbuild/mesonmain.py", line 140, in run
    return options.run_func(options)
  File "/nix/store/n9vj7i7armczjs1x7qzyqhfhzfidrv62-meson-0.56.0/lib/python3.8/site-packages/mesonbuild/minstall.py", line 554, in run
    installer.do_install(datafilename)
  File "/nix/store/n9vj7i7armczjs1x7qzyqhfhzfidrv62-meson-0.56.0/lib/python3.8/site-packages/mesonbuild/minstall.py", line 375, in do_install
    self.install_data(d)
  File "/nix/store/n9vj7i7armczjs1x7qzyqhfhzfidrv62-meson-0.56.0/lib/python3.8/site-packages/mesonbuild/minstall.py", line 406, in install_data
    if self.do_copyfile(fullfilename, outfilename, makedirs=(d.dirmaker, outdir)):
  File "/nix/store/n9vj7i7armczjs1x7qzyqhfhzfidrv62-meson-0.56.0/lib/python3.8/site-packages/mesonbuild/minstall.py", line 266, in do_copyfile
    dirmaker.makedirs(outdir, exist_ok=True)
  File "/nix/store/n9vj7i7armczjs1x7qzyqhfhzfidrv62-meson-0.56.0/lib/python3.8/site-packages/mesonbuild/minstall.py", line 63, in makedirs
    os.makedirs(path, exist_ok=exist_ok)
  File "/nix/store/jdp800qwb3v330ggl6iq722ww96q2444-python3-3.8.6/lib/python3.8/os.py", line 213, in makedirs
    makedirs(head, exist_ok=exist_ok)
  File "/nix/store/jdp800qwb3v330ggl6iq722ww96q2444-python3-3.8.6/lib/python3.8/os.py", line 213, in makedirs
    makedirs(head, exist_ok=exist_ok)
  File "/nix/store/jdp800qwb3v330ggl6iq722ww96q2444-python3-3.8.6/lib/python3.8/os.py", line 213, in makedirs
    makedirs(head, exist_ok=exist_ok)
  File "/nix/store/jdp800qwb3v330ggl6iq722ww96q2444-python3-3.8.6/lib/python3.8/os.py", line 223, in makedirs
    mkdir(name, mode)
PermissionError: [Errno 13] Permission denied: '/usr'
FAILED: meson-install 
/nix/store/n9vj7i7armczjs1x7qzyqhfhzfidrv62-meson-0.56.0/bin/meson install --no-rebuild
ninja: build stopped: subcommand failed.
```
