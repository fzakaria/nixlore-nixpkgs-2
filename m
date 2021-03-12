From: "yurkobb" <yurkobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Racket 8.0: `raco test` broken
Date: Fri, 12 Mar 2021 19:05:55 +0000
Message-ID: <116086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116086
X-GitHub-Login: yurkobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Running `raco test` fails when running with more than one file on the command line. Possibly related to #114993. 

**To Reproduce**
Steps to reproduce the behavior:
1. Create a `temp.rkt` file with the following contents:
    ```racket
    #lang racket/base
    
    (require rackunit)
    
    (check-equal? 0 42)
     ```
2. `cp temp.rkt temp2.rkt`
3. run `raco test temp.rkt temp2.rkt`
4. get an error:
    ```
    raco test: "temp.rkt"
    temp.rkt: find-exe: can't find Racket executable for variant cs
    raco test: "temp2.rkt"
    temp2.rkt: find-exe: can't find Racket executable for variant cs
    2/2 test failures
    ```

**Notify maintainers**
@henrytill @vrthra

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.18, NixOS, 20.09.3403.1c7f02b0b9f (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.3436.6be212cce73, unstable-21.05pre275822.916ee862e87"`
 - channels(yurb): `"nixos-20.03-20.03.2351.f8248ab6d9e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: racket
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116086
