From: "volb" <volb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_can=E2=80=99t_be_installed_on_MBR+UEFI_system?=
Date: Sat, 30 May 2020 15:36:01 +0000
Message-ID: <89197.c636347579@nixpkgs.nixlore.dev>
In-Reply-To: <89197@nixpkgs.nixlore.dev>
References: <89197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89197#issuecomment-636347579
X-GitHub-Login: volb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nixos@nixos:~]$ sudo nixos-install
building the configuration in /mnt/etc/nixos/configuration.nix...
copying channel...
installing the boot loader...
setting up /etc...
File system "/dev/block/8:3" has wrong type for an EFI System Partition (ESP).
Traceback (most recent call last):
  File "/nix/store/6x3nd2fn1v3rqr3qns95gdmsxj4jazhs-systemd-boot-builder.py", line 240, in <module>
    main()
  File "/nix/store/6x3nd2fn1v3rqr3qns95gdmsxj4jazhs-systemd-boot-builder.py", line 197, in main
    subprocess.check_call(["/nix/store/7avxs5gsi32ci1v8qpvr3sqc15fnx90q-systemd-243.7/bin/bootctl", "--path=/boot", "install"])
  File "/nix/store/55b9ip7xkpimaccw9pa0vacy5q94f5xa-python3-3.7.6/lib/python3.7/subprocess.py", line 363, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['/nix/store/7avxs5gsi32ci1v8qpvr3sqc15fnx90q-systemd-243.7/bin/bootctl', '--path=/boot', 'install']' returned non-zero exit status 1.
```
I used `gdisk` to convert to GPT and now I get this error.
