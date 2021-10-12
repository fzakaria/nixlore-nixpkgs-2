From: "sevanspowell" <sevanspowell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using "ncurses" in LD_LIBRARY_PATH fails
Date: Tue, 12 Oct 2021 04:51:29 +0000
Message-ID: <141323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141323
X-GitHub-Login: sevanspowell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Using ncurses the in the LD_LIBRARY_PATH of a nix-shell fails with the following error:

```
bash: /nix/store/gk42f59363p82rg2wv2mfy71jn5w4q4c-glibc-2.32-48/lib/libc.so.6: version `GLIBC_2.33' not found (required by /nix/store/jzjqfff4cldlm2wpld313a2s1v6r3ycb-ncurses-6.2/lib/libncursesw.so.6)
```

```
...
mkShell rec {
  name = "some-env";

  libs = [ ncurses ];

  # This does not fail
  nobuildPhase = "echo ${lib.makeLibraryPath libs}";

  # This DOES fail
  LD_LIBRARY_PATH = lib.makeLibraryPath libs;
}
```

### Steps To Reproduce
I have made a [small reproduction example](https://github.com/sevanspowell/glibc-233-repro).

Steps to reproduce the behavior:
1. git clone git@github.com:sevanspowell/glibc-233-repro.git
2. cd glibc-233-repro
3. nix-shell

### Expected behavior
I expect to be able to enter a nix-shell.

### Notify maintainers
glibc maintainers:
@edolstra @Ma27 

### Additional context

Affected versions (at least, not exclusively): 
  - master (73afb8e8a1d4778e664d1280463448745aca0668)
  - nixpkgs-unstable (ee084c02040e864eeeb4cf4f8538d92f7c675671)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.48, NixOS, 21.05.1471.a7512bb64b1 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: ncurses glibc
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141323
