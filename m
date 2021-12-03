From: "Thrimbda" <Thrimbda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: fix conditional, undefined variable
Date: Fri, 03 Dec 2021 13:56:38 +0000
Message-ID: <132688.c985540556@nixpkgs.nixlore.dev>
In-Reply-To: <132688@nixpkgs.nixlore.dev>
References: <132688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132688#issuecomment-985540556
X-GitHub-Login: Thrimbda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any news on this? I just ran into the issue unfortunately- -
```text
~/Work/dotfiles λ sudo /nix/store/mxx255r92fd3mwa8m0b620z1k20fng8m-nixos-system-threenixos-21.11.20211107.c935f5e/bin/switch-to-configuration boot                   master
could not find any previously installed systemd-boot
Traceback (most recent call last):
  File "/nix/store/9hnwjfz3jwpa4181s4hyqs07p1qksg9a-systemd-boot", line 270, in main
    write_entry(*gen, machine_id)
  File "/nix/store/9hnwjfz3jwpa4181s4hyqs07p1qksg9a-systemd-boot", line 116, in write_entry
    kernel = copy_from_profile(profile, generation, specialisation, "kernel")
  File "/nix/store/9hnwjfz3jwpa4181s4hyqs07p1qksg9a-systemd-boot", line 90, in copy_from_profile
    copy_if_not_exists(store_file_path, "/boot%s" % (efi_file_path))
  File "/nix/store/9hnwjfz3jwpa4181s4hyqs07p1qksg9a-systemd-boot", line 25, in copy_if_not_exists
    shutil.copyfile(source, dest)
  File "/nix/store/8dxxjbiyxwkvh53q5kh6nydla2anacgi-python3-3.9.6/lib/python3.9/shutil.py", line 264, in copyfile
    with open(src, 'rb') as fsrc, open(dst, 'wb') as fdst:
FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/h749dg84ly9a9dh6iwjd9y94j0yjcjv3-source/kernel'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/9hnwjfz3jwpa4181s4hyqs07p1qksg9a-systemd-boot", line 306, in <module>
    main()
  File "/nix/store/9hnwjfz3jwpa4181s4hyqs07p1qksg9a-systemd-boot", line 276, in main
    print("ignoring profile '{}' in the list of boot entries because of the following error:\n{}".format(profile, e), file=sys.stderr)
UnboundLocalError: local variable 'profile' referenced before assignment

```
