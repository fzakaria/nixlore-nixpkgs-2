From: "badele" <badele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ansible-lint: ModuleNotFoundError: No module named 'ruamel.yaml' when run
Date: Sun, 10 Sep 2023 15:29:46 +0000
Message-ID: <252984.c1712843474@nixpkgs.nixlore.dev>
In-Reply-To: <252984@nixpkgs.nixlore.dev>
References: <252984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252984#issuecomment-1712843474
X-GitHub-Login: badele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, i have same issue with the nixos-unstable-20230614, i updated to nixos-unstable-20230908, it's seem work like a charm 

`> nix-info -m`
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.51, NixOS, 23.11 (Tapir), 23.11.20230908.db9208a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(badele): `"nixpkgs"`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/home/badele/.nix-defexpr/channels/nixpkgs`
 ```

`> ansible-lint /tmp/test.yaml`
```
WARNING  Listing 1 violation(s) that are fatal
yaml[line-length]: Line too long (184 > 160 characters)
/tmp/test.yaml:21

Read documentation for instructions on how to ignore specific rule violations.

                Rule Violation Summary
 count tag               profile rule associated tags
     1 yaml[line-length] basic   formatting, yaml

Failed: 1 failure(s), 0 warning(s) on 1 files. Last profile that met the validation criteria was 'min'.
A new release of ansible-lint is available: 6.18.0 → 6.19.0
```
