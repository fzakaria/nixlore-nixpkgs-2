From: "dnadlinger" <dnadlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arpack fails to build under aarch64 Darwin
Date: Thu, 23 Dec 2021 13:45:55 +0000
Message-ID: <140041.c1000315806@nixpkgs.nixlore.dev>
In-Reply-To: <140041@nixpkgs.nixlore.dev>
References: <140041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140041#issuecomment-1000315806
X-GitHub-Login: dnadlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue should be renamed "gfortran broken on aarch64-darwin", as it is not specific to arpack:
```
$ nix-shell -p gfortran
$ cat > hello.f90
program hello
  print *, 'Hello, World!'
end program hello
^D
$ gfortran hello.f90
f951: Warning: command-line option ‘-iframework /nix/store/c63d4im7hj8273hlrgsnin5kcj7cg6ad-apple-framework-CoreFoundation-11.0.0/Library/Frameworks’ is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command-line option ‘-iframework /nix/store/c63d4im7hj8273hlrgsnin5kcj7cg6ad-apple-framework-CoreFoundation-11.0.0/Library/Frameworks’ is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command-line option ‘-Wformat=1’ is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command-line option ‘-Wformat-security’ is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: ‘-Werror=’ argument ‘-Werror=format-security’ is not valid for Fortran
/tmp/ccZiB8pb.s:24:15: error: index must be an integer in range [-256, 255].
        ldr     x2, [x2, ___stack_chk_guard];momd
                         ^
/tmp/ccZiB8pb.s:46:15: error: index must be an integer in range [-256, 255].
        ldr     x0, [x0, ___stack_chk_guard];momd
                         ^
```
