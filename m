From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Fri, 07 Oct 2022 01:50:34 +0000
Message-ID: <194310.r1133814859@nixpkgs.nixlore.dev>
In-Reply-To: <194310@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#pullrequestreview-1133814859
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The update script is still failing when run from outside the root, but other than that, everything seems to be working and I think it's a `+1` from me.
```
130 at@dev:/home/at/code/system/nixpkgs/pkgs/tools/networking/curl-impersonate# ./update.py
error: cannot evaluate a function that has an argument without a value ('lib')

       Nix attempted to evaluate a function as a top level expression; in
       this case it must have its arguments supplied either by default
       values, or passed explicitly with '--arg' or '--argstr'. See
       https://nixos.org/manual/nix/stable/expressions/language-constructs.html#functions.

       at /home/at/code/system/nixpkgs/pkgs/tools/networking/curl-impersonate/default.nix:1:3:

            1| { lib
             |   ^
            2| , stdenv
error: cannot evaluate a function that has an argument without a value ('lib')

       Nix attempted to evaluate a function as a top level expression; in
       this case it must have its arguments supplied either by default
       values, or passed explicitly with '--arg' or '--argstr'. See
       https://nixos.org/manual/nix/stable/expressions/language-constructs.html#functions.

       at /home/at/code/system/nixpkgs/pkgs/tools/networking/curl-impersonate/default.nix:1:3:

            1| { lib
             |   ^
            2| , stdenv
error: cannot evaluate a function that has an argument without a value ('lib')

       Nix attempted to evaluate a function as a top level expression; in
       this case it must have its arguments supplied either by default
       values, or passed explicitly with '--arg' or '--argstr'. See
       https://nixos.org/manual/nix/stable/expressions/language-constructs.html#functions.

       at /home/at/code/system/nixpkgs/pkgs/tools/networking/curl-impersonate/default.nix:1:3:

            1| { lib
             |   ^
            2| , stdenv
update-source-version: error: Could not find attribute 'curl-impersonate'!
Traceback (most recent call last):
  File "/home/at/code/system/nixpkgs/pkgs/tools/networking/curl-impersonate/./update.py", line 100, in <module>
    subprocess.run(['update-source-version', attr, version, f'--file={pkgpath}'], check=True)
  File "/nix/store/ay0kw1fy63pwa8n06wvm89d4p30jsajy-python3-3.10.7/lib/python3.10/subprocess.py", line 524, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command '['update-source-version', 'curl-impersonate', '0.5.3', '--file=/home/at/code/system/nixpkgs/pkgs/tools/networking/curl-impersonate/default.nix']' returned non-zero exit status 1.
```
