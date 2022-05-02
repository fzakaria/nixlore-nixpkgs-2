From: "dyaso" <dyaso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UE5 (Unreal Engine 5 Game Engine)
Date: Mon, 02 May 2022 23:07:05 +0000
Message-ID: <124963.c1115451459@nixpkgs.nixlore.dev>
In-Reply-To: <124963@nixpkgs.nixlore.dev>
References: <124963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124963#issuecomment-1115451459
X-GitHub-Login: dyaso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to install [62eeb15105](https://github.com/juliosueiras/nixpkgs/tree/62eeb151055c8241e00c8d504590def07b5385b5) keeps failing for me with `error: Too many open files` .

This is the end of the output:
```
  /nix/store/zz53xrgqi4z0r2g9sgq5y9xhxdyvb61w-629161f1442cc070f84ca259e983259288e25a85.drv
  /nix/store/zz7k2dvk4dacixsgz899v4gsd93rdi0s-4b04e4b958292f22dda67f4b10168f4465a1e5da.drv
  /nix/store/zz9n51hqiysywrwmnvnl4ybjgki5mip5-f7a44be87cd8b2cc22a5c6580998902cd597ffac.drv
  /nix/store/xsah6clnmk6qkhgq4mgndbv9amrvhj9s-link-deps.sh.drv
  /nix/store/djqgp32g9nppwdlw1c65vq9qm8w9akas-ue5-unwrapped-5.0.1.drv
  /nix/store/7p3hypzpy1263fqwk3wp9sm8lldb8r4d-run-ue5.drv
  /nix/store/9l5jyhh2l365741h5m9q1gcf44vzvrzx-NVIDIA-Linux-x86_64-510.39.01.run.drv
  /nix/store/q2jw4zpp4zqxm6s65fpgs587vvkhpb07-nvidia-x11-510.39.01-5.15.34.drv
  /nix/store/b5szdf0zsrv6p2jsdxfhs95rfg8lhn47-UnrealEditor-usr-multi.drv
  /nix/store/dpnbwavz2a0gxr144lzwqxi0sy868fj3-UnrealEditor-init.drv
  /nix/store/lp5bvwgirryki7fl8an28b7x9pj5b4s9-ldconfig.drv
  /nix/store/m7mi8qrqpmkwr1j1c4lnhjd4drf3n3yx-profile.drv
  /nix/store/n9pfh8f189czc072dgnd9px7jigsy8hz-UnrealEditor-chrootenv-etc.drv
  /nix/store/gqfz9vfrcydhiaa393w6945bl27w5jmj-UnrealEditor-usr-target.drv
  /nix/store/m6v27rp04nwf2rnc5m94b2r4y27knf40-UnrealEditor-fhs.drv
  /nix/store/lzrsh8kg3pi79zzh31r73q660c2yk28y-UnrealEditor.drv
  /nix/store/bcn9i9rf31y36ynwlnmvnxsj72vcjr6d-UnrealEditor.drv
building '/nix/store/jahqlpa0mrnxzp43drlb2qvgdzmlkw1d-builder.pl.drv'...
building '/nix/store/lp5bvwgirryki7fl8an28b7x9pj5b4s9-ldconfig.drv'...
building '/nix/store/m7mi8qrqpmkwr1j1c4lnhjd4drf3n3yx-profile.drv'...
error: opening directory '/nix/store/pjwr9vhy4npycfgifhn5vx0xj24xwv7f-b4cc1896317297900c5e91fe25eb2f0c7a2cea8c': Too many open files
```
`ulimit -n` reports 1024, am going to try raising it using https://stackoverflow.com/questions/70473410/how-do-i-increase-the-limit-on-the-number-of-open-files-in-nixos

Edit: raising it to 65536 didn't help

... doing a system upgrade from 21.05 to 21.11 now
