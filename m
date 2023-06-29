From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davinci-resolve: 17.4.3 -> 18.1.4
Date: Thu, 29 Jun 2023 21:07:34 +0000
Message-ID: <240549.c1613810733@nixpkgs.nixlore.dev>
In-Reply-To: <240549@nixpkgs.nixlore.dev>
References: <240549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240549#issuecomment-1613810733
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after successful build, there are still missing dependencies/libs like `libdbus-1.so.3` so was not able to run

```
let-env 'NIXPKGS_ALLOW_UNFREE' = 1; nix build --impure '/mnt/pro/dev/org.nixos/nixpkgs/davinci-resolve#davinci-resolve'
[1/19/24 built, 870 copied (2876.4/2879.7 MiB), 641.4 MiB DL] building davinci-resolve-18.1.4 (unpackPhase): unpacking source archive /nix/store/rfxva36fcys7lmmqlmdjh1m6006zmgzy-davinci-reso[[1/19/24 built, 870 copied (2876.4/2879.7 MiB), 641.4 MiB DL] building davinci-resolve-18.1.4 (fixupPhase): shrinking /nix/store/j525zvvzcahpd4pjz62zx3dmwdip4q6g-davinci-resolve-18.1.4/libs[1[1/19/24 built, 870 copied (2876.4/2879.7 [1/19/24 built, 870 copied (2876.4/2879.7 MiB), 641.4 λ yuu @ li-nixos in /mnt/pro/dev/org.nixos/nixpkgs/davinci-resolve

./result/bin/davinci-resolve
/nix/store/j525zvvzcahpd4pjz62zx3dmwdip4q6g-davinci-resolve-18.1.4/bin/resolve: error while loading shared libraries: libdbus-1.so.3: cannot open shared object file: No such file or directory
```

i just added dbus as dependency, but I'm afraid other dependencies for run-time will be missing as well

We appreciate help to find if any dependency still is missing. That is, help building from scratch to find out (as building davinci-resolve takes some time and uses full computing resources on my current machine, and ofborg won't eval/build nonfree derivations like davinci-resolve)

```
export NIXPKGS_ALLOW_UNFREE=1
nix build --print-build-logs --impure '/path/to/nixpkgs#davinci-resolve'
...
./result/bin/davinci-resolve
```

if davinci-resolve still errors with something like `error while loading shared libraries: libdbus-1.so.3...`, try to e.g. `nix-locate libdbus-1.so.3` to find which package has that, and add as dependency just as I did with dbus. Then 

```
unlink result
sudo nix-collect-garbage --delete-old
```

and redo the 

```
export NIXPKGS_ALLOW_UNFREE=1
nix build --print-build-logs --impure '/path/to/nixpkgs#davinci-resolve'
...
./result/bin/davinci-resolve
```

https://github.com/NixOS/nixpkgs/issues/238026#issuecomment-1613715624 could give hints on what libraries/dependencies davinci resolve 18.1.4 needs
