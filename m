From: "yilozt" <yilozt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: octave.withPackages.statistics 1.4.2
Date: Fri, 10 Mar 2023 05:49:01 +0000
Message-ID: <220439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220439
X-GitHub-Login: yilozt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1.  Install octave with `statistics` packages in `shell.nix`:
    ```nix
    with import <nixpkgs> { };
    pkgs.mkShell {
      buildInputs = [
        (octave.withPackages (opkgs: with opkgs; [ statistics ]))
      ];
    }
    ```
2. run `nix-shell`

### Build log
```console
this derivation will be built:
  /nix/store/fxkh0nq0isbm6qkxyy7b1l0b0xdikm5p-octave-7.3.0-env.drv
building '/nix/store/fxkh0nq0isbm6qkxyy7b1l0b0xdikm5p-octave-7.3.0-env.drv'...
created 6 symlinks in user environment
error: parse error near line 66 of file /nix/store/s2yrs1r6ls50mjhf866fsv9ff3bhmv5v-octave-7.3.0-env/share/octave/octave_packages/statistics-1.4.2/dendrogram.m

  nodecount: invalid use of symbol as both variable and command

>>>       nodecount +=1;
         ^
error: called from
    doc_cache_create>create_cache at line 116 column 20
    gen_doc_cache_in_dir>@<anonymous> at line 150 column 16
    doc_cache_create>gen_doc_cache_in_dir at line 151 column 9
    doc_cache_create at line 62 column 12
    install>generate_lookfor_cache at line 840 column 5
    install at line 241 column 7
    pkg at line 612 column 9
error: ignoring const execution_exception& while preparing to exit
error: builder for '/nix/store/fxkh0nq0isbm6qkxyy7b1l0b0xdikm5p-octave-7.3.0-env.drv' failed with exit code 1;
       last 10 log lines:
       >          ^
       > error: called from
       >     doc_cache_create>create_cache at line 116 column 20
       >     gen_doc_cache_in_dir>@<anonymous> at line 150 column 16
       >     doc_cache_create>gen_doc_cache_in_dir at line 151 column 9
       >     doc_cache_create at line 62 column 12
       >     install>generate_lookfor_cache at line 840 column 5
       >     install at line 241 column 7
       >     pkg at line 612 column 9
       > error: ignoring const execution_exception& while preparing to exit
       For full logs, run 'nix log /nix/store/fxkh0nq0isbm6qkxyy7b1l0b0xdikm5p-octave-7.3.0-env.drv'.
```
### Additional context

- nix-channel: nixos-unstable

### Notify maintainers

@doronbehar @KarlJoad

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.1, NixOS, 23.05 (Stoat), 23.05.20230301.a08d697`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `""`
 - channels(luo): `"nixpkgs"`
 - nixpkgs: `/home/luo/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220439
