From: "N0lim" <N0lim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zeronet does not start
Date: Sat, 17 Jul 2021 16:57:45 +0000
Message-ID: <130466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130466
X-GitHub-Login: N0lim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### I added the package to /etc/nixos/configuration.nix

...
environment.systemPackages = with pkgs; [
                gutenprint hplip splix
                zeronet
                wget
                firefox chromium
                emacs leiningen git
                gimp
                libreoffice
                tdesktop
                gnunet
                obs-studio kdenlive ffmpeg mpv
                earlyoom
                clamav
        ];
...

### start zeronet

[n0lim@nixos-PC:~]$ zeronet

 `-` Starting ZeroNet...
ERROR:root:Unhandled exception: [Errno 30] Read-only file system: './data'
Traceback (most recent call last):
  File "/nix/store/zv13i0sj2g8slw7jwpdmsr4ksajv526x-zeronet-0.7.1/share/zeronet.py", line 16, in main
    import main
  File "/nix/store/zv13i0sj2g8slw7jwpdmsr4ksajv526x-zeronet-0.7.1/share/src/main.py", line 24, in <module>
    os.mkdir(config.data_dir)
OSError: [Errno 30] Read-only file system: './data'
Traceback (most recent call last):
  File "/nix/store/zv13i0sj2g8slw7jwpdmsr4ksajv526x-zeronet-0.7.1/share/zeronet.py", line 16, in main
    import main
  File "/nix/store/zv13i0sj2g8slw7jwpdmsr4ksajv526x-zeronet-0.7.1/share/src/main.py", line 24, in <module>
    os.mkdir(config.data_dir)
OSError: [Errno 30] Read-only file system: './data'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/zv13i0sj2g8slw7jwpdmsr4ksajv526x-zeronet-0.7.1/share/zeronet.py", line 137, in <module>
    start()
  File "/nix/store/zv13i0sj2g8slw7jwpdmsr4ksajv526x-zeronet-0.7.1/share/zeronet.py", line 133, in start
    main()
  File "/nix/store/zv13i0sj2g8slw7jwpdmsr4ksajv526x-zeronet-0.7.1/share/zeronet.py", line 28, in main
    traceback.print_exc(file=open(error_log_path, "w"))
FileNotFoundError: [Errno 2] No such file or directory: './log/error.log'

Starting with sudo nothing changes (issuing the same error)

Starting with Application launcher, there is no reaction (absolutely, the system does not issue errors and does not launch the application)

**Notify maintainers**

@fgaz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130466
