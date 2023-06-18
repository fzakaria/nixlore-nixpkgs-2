From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pre-commit` can't find modules
Date: Sun, 18 Jun 2023 01:20:12 +0000
Message-ID: <238345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238345
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`pre-commit` just doesn't seem to work for me any longer.
```console
pre-commit run --all-files                                                                                                                                                                                           
Check hooks apply to the repository......................................Failed                                                                                                                                      
- hook id: check-hooks-apply                                                                              
- exit code: 1                                                                                                                                                                                                       
                                                                                                                                                                                                                     
Traceback (most recent call last):                                                                                                                                                                                   
  File "/nix/store/6qk2ybm2yx2dxmx9h4dikr1shjhhbpfr-python3-3.10.11/lib/python3.10/runpy.py", line 196, in _run_module_as_main                                                                                       
    return _run_code(code, main_globals, None,                                                                                                                                                                       
  File "/nix/store/6qk2ybm2yx2dxmx9h4dikr1shjhhbpfr-python3-3.10.11/lib/python3.10/runpy.py", line 86, in _run_code                                                                                                  
    exec(code, run_globals)                                                                                                                                                                                          
  File "/nix/store/z5ahhpxfx6jpcsn8r4lx96a93a7vpj33-pre-commit-3.3.3/lib/python3.10/site-packages/pre_commit/meta_hooks/check_hooks_apply.py", line 7, in <module>                                                   
    from pre_commit import git                                                                                                                                                                                       
  File "/nix/store/z5ahhpxfx6jpcsn8r4lx96a93a7vpj33-pre-commit-3.3.3/lib/python3.10/site-packages/pre_commit/git.py", line 9, in <module>                                                                            
    from pre_commit.util import CalledProcessError                                                                                                                                                                   
  File "/nix/store/z5ahhpxfx6jpcsn8r4lx96a93a7vpj33-pre-commit-3.3.3/lib/python3.10/site-packages/pre_commit/util.py", line 16, in <module>                                                                          
    from pre_commit import parse_shebang                                                                                                                                                                             
  File "/nix/store/z5ahhpxfx6jpcsn8r4lx96a93a7vpj33-pre-commit-3.3.3/lib/python3.10/site-packages/pre_commit/parse_shebang.py", line 7, in <module>
    from identify.identify import parse_shebang_from_file                                                                                                                                                            
ModuleNotFoundError: No module named 'identify'  

pre-commit run --all-files                                                                                                                                                                                           
Check hooks apply to the repository......................................Failed                                                                                                                                      
- hook id: check-hooks-apply                                                                              
- exit code: 1                                                                                                                                                                                                       
                                                                                                                                                                                                                     
Traceback (most recent call last):                                                                                                                                                                                   
  File "/nix/store/6qk2ybm2yx2dxmx9h4dikr1shjhhbpfr-python3-3.10.11/lib/python3.10/runpy.py", line 196, in _run_module_as_main                                                                                       
    return _run_code(code, main_globals, None,                                                                                                                                                                       
  File "/nix/store/6qk2ybm2yx2dxmx9h4dikr1shjhhbpfr-python3-3.10.11/lib/python3.10/runpy.py", line 86, in _run_code                                                                                                  
    exec(code, run_globals)                                                                                                                                                                                          
  File "/nix/store/z5ahhpxfx6jpcsn8r4lx96a93a7vpj33-pre-commit-3.3.3/lib/python3.10/site-packages/pre_commit/meta_hooks/check_hooks_apply.py", line 7, in <module>                                                   
    from pre_commit import git                                                                                                                                                                                       
  File "/nix/store/z5ahhpxfx6jpcsn8r4lx96a93a7vpj33-pre-commit-3.3.3/lib/python3.10/site-packages/pre_commit/git.py", line 9, in <module>                                                                            
    from pre_commit.util import CalledProcessError                                                                                                                                                                   
  File "/nix/store/z5ahhpxfx6jpcsn8r4lx96a93a7vpj33-pre-commit-3.3.3/lib/python3.10/site-packages/pre_commit/util.py", line 16, in <module>                                                                          
    from pre_commit import parse_shebang                                                                                                                                                                             
  File "/nix/store/z5ahhpxfx6jpcsn8r4lx96a93a7vpj33-pre-commit-3.3.3/lib/python3.10/site-packages/pre_commit/parse_shebang.py", line 7, in <module>
    from identify.identify import parse_shebang_from_file                                                                                                                                                            
ModuleNotFoundError: No module named 'identify'
```
### Steps To Reproduce

I have a `flake.nix` like this:
```nix
{
  description = "Dev env";
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    flake-compat.url = "github:edolstra/flake-compat";
    flake-compat.flake = false;
  };
  outputs = {
    nixpkgs,
    flake-utils,
    ...
  }:
    flake-utils.lib.eachDefaultSystem (system: let
      pkgs = import nixpkgs {
        inherit system;
        overlays = [];
      };
    in {
      devShells.default = pkgs.mkShell {
        name = "dev-env";
        buildInputs = with pkgs; [
          just
          mariadb
          mycli
          pre-commit
        ];
        shellHook = ''
          pre-commit install
        '';
      };
    });
}
```
Running `pre-commit run --all-files` in the Nix env fails.

### Expected behavior

`pre-commit run --all-files` works. This was working until the last week or two I think.

### Notify maintainers

- @borisbabic
- @FRidh
- @MatrixManAtYrService

### Metadata

The `nixpkgs` rev for the flake is at `7cc30fd5372ddafb3373c318507d9932bd74aafe`.
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.7, NixOS, 23.11 (Tapir), 23.11pre494015.0eeebd64de8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/238345
