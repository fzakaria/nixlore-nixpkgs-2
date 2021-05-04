From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/acme: Ensure certs are always protected
Date: Tue, 04 May 2021 23:40:47 +0000
Message-ID: <121750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121750
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per #121293, I ensured the UMask is set correctly
and removed any unnecessary chmod/chown/chgrp commands.
The test suite already partially covered permissions
checking but I added an extra check for the selfsigned
cert permissions.

For context, these are the permissions applied by lego/minica with the UMask set but not any of the chmods:
```
selfsigned out:
-rw------- 1 acme nginx 1176 May  4 20:40 cert.pem
-rw------- 1 acme nginx 1200 May  4 20:40 chain.pem
-rw-r----- 1 acme nginx 2376 May  4 20:40 fullchain.pem
-rw-r----- 1 acme nginx 4055 May  4 20:40 full.pem
-rw------- 1 acme nginx 1679 May  4 20:40 key.pem
accounts:
drwx------ 3 acme nginx 4096 May  4 20:13 acme.test
certificates:
-rw------- 1 acme nginx 2233 May  4 20:13 a.example.test.crt
-rw------- 1 acme nginx 1208 May  4 20:13 a.example.test.issuer.crt
-rw------- 1 acme nginx  149 May  4 20:13 a.example.test.json
-rw------- 1 acme nginx  227 May  4 20:13 a.example.test.key
-rw-r--r-- 1 acme nginx   21 May  4 20:13 domainhash.txt
out:
lrwxrwxrwx 1 acme nginx   13 May  4 20:13 cert.pem -> fullchain.pem
-rw------- 1 acme nginx 1208 May  4 20:13 chain.pem
-rw------- 1 acme nginx 2233 May  4 20:13 fullchain.pem
-rw-r----- 1 acme nginx 2460 May  4 20:13 full.pem
-rw------- 1 acme nginx  227 May  4 20:13 key.pem
-rw-r--r-- 1 acme nginx    0 May  4 20:13 renewed
```
We use group access to control access to the certs in other services, so the module will apply a chmod 640 to the out directory.

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121750
base-commit: e9d4e7fc5fb5f625312ffe31b9821af24b06df51
