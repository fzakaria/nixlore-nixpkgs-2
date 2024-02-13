From: "leonschoorl" <leonschoorl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghdl-llvm is missing zlib at runtime
Date: Tue, 13 Feb 2024 17:13:27 +0000
Message-ID: <113401.c1942034720@nixpkgs.nixlore.dev>
In-Reply-To: <113401@nixpkgs.nixlore.dev>
References: <113401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113401#issuecomment-1942034720
X-GitHub-Login: leonschoorl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a difference between installing ghdl-llvm in nixos and opening a nix-shell with that package.
In `/etc/nixos/configuration` I've got:
```nix
users.users.leon.packages = with pkg; [... ghdl-llvm]
```

Then ghdl doesn't work:
```
$ ls -l `which ghdl`
lrwxrwxrwx 1 root root 68  1 jan  1970 /etc/profiles/per-user/leon/bin/ghdl -> /nix/store/611v6fm0f6m2fcmlwnyj7c86zf8jzhq2-ghdl-llvm-3.0.0/bin/ghdl

$ ghdl -a hello.vhdl 

$ ghdl -e hello_world
/nix/store/idiaraknw071d20nlqp49s18gbvw4wa0-binutils-2.40/bin/ld: cannot find -lz: No such file or directory
collect2: error: ld returned 1 exit status
```

But if I open a nix-shell with ghdl-llvm, it does work:
```
$ nix-shell -p ghdl-llvm

[nix-shell]$ ls -l `which ghdl`
-r-xr-xr-x 1 root root 5249328 jan  1  1970 /nix/store/611v6fm0f6m2fcmlwnyj7c86zf8jzhq2-ghdl-llvm-3.0.0/bin/ghdl

[nix-shell]$ ghdl -a hello.vhdl

[nix-shell]$ ghdl -e hello_world

[nix-shell]$ ghdl -r hello_world
Hello world!
```

As you can see it uses the same binary from the store, but the environment is different somehow.


### Metadata
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.13, NixOS, 23.11 (Tapir), 23.11.4195.809cca784b9f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
