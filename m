From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-guest-agent: fix start service
Date: Thu, 28 Jan 2021 07:55:29 +0000
Message-ID: <110927.rc565883660@nixpkgs.nixlore.dev>
In-Reply-To: <110927.rc565668245@nixpkgs.nixlore.dev>
References: <110927@nixpkgs.nixlore.dev> <110927.rc565668245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110927#discussion_r565883660
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -163,6 +163,8 @@ stdenv.mkDerivation rec {
>                    $out/bin/qemu-kvm \
>                    --add-flags "\$([ -e /dev/kvm ] && echo -enable-kvm)"
>      fi
> +    # Delete empty directory
> +    rm -r $out/var

Not working this hack:
```
[2/3] Installing files.version.h with a custom command (wrapped by meson to capture output)
Installing subdir /build/qemu-5.2.0/qga/run to /var/run
Traceback (most recent call last):
  File "/nix/store/64a3a5vnjc9j04n1kf1f2d4j6sy8p15m-meson-0.56.0/lib/python3.8/site-packages/mesonbuild/mesonmain.py", line 140, in run
    return options.run_func(options)
  File "/nix/store/64a3a5vnjc9j04n1kf1f2d4j6sy8p15m-meson-0.56.0/lib/python3.8/site-packages/mesonbuild/minstall.py", line 554, in run
    installer.do_install(datafilename)
  File "/nix/store/64a3a5vnjc9j04n1kf1f2d4j6sy8p15m-meson-0.56.0/lib/python3.8/site-packages/mesonbuild/minstall.py", line 371, in do_install
    self.install_subdirs(d) # Must be first, because it needs to delete the old subtree.
  File "/nix/store/64a3a5vnjc9j04n1kf1f2d4j6sy8p15m-meson-0.56.0/lib/python3.8/site-packages/mesonbuild/minstall.py", line 397, in install_subdirs
    d.dirmaker.makedirs(full_dst_dir, exist_ok=True)
  File "/nix/store/64a3a5vnjc9j04n1kf1f2d4j6sy8p15m-meson-0.56.0/lib/python3.8/site-packages/mesonbuild/minstall.py", line 63, in makedirs
    os.makedirs(path, exist_ok=exist_ok)
  File "/nix/store/2wwb85hrvvfzkhrlwcj3pqi60nlbi9cq-python3-3.8.7/lib/python3.8/os.py", line 213, in makedirs
    makedirs(head, exist_ok=exist_ok)
  File "/nix/store/2wwb85hrvvfzkhrlwcj3pqi60nlbi9cq-python3-3.8.7/lib/python3.8/os.py", line 223, in makedirs
    mkdir(name, mode)
PermissionError: [Errno 13] Permission denied: '/var'
FAILED: meson-install
/nix/store/64a3a5vnjc9j04n1kf1f2d4j6sy8p15m-meson-0.56.0/bin/meson install --no-rebuild
ninja: build stopped: subcommand failed.

```
