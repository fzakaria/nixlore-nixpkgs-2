From: "armijnhemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.qiling: missing dependency pyyaml
Date: Sat, 19 Mar 2022 20:00:38 +0000
Message-ID: <164892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164892
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

python3Packages.qiling seems to be missing a dependency `pyyaml` which was introduced in 1.4.1 (the current version in nixpkgs, 1.4.2 has already been released, so probably should be updated). The build fails:

```
Executing pipInstallPhase
/build/qiling-1.4.1/dist /build/qiling-1.4.1
Processing ./qiling-1.4.1-py3-none-any.whl
Requirement already satisfied: capstone>=4.0.1 in /nix/store/xivj08is1hlmgj2gz8alnxi00h0yq8zn-python3.9-capstone-4.0.2/lib/python3.9/site-packages (from qiling==1.4.1) (4.0.2)
Requirement already satisfied: gevent>=20.9.0 in /nix/store/0sjcrj928cn5nwhc14arp929cnhsvlls-python3.9-gevent-21.12.0/lib/python3.9/site-packages (from qiling==1.4.1) (21.12.0)
Requirement already satisfied: unicorn>=2.0.0-rc5 in /nix/store/pynr6rnjjjpmxyzvrzr6nv7n18swx9a2-python3.9-unicorn-2.0.0-rc5/lib/python3.9/site-packages (from qiling==1.4.1) (2.0.0rc5.post1)
ERROR: Could not find a version that satisfies the requirement pyyaml>=6.0 (from qiling) (from versions: none)
ERROR: No matching distribution found for pyyaml>=6.0
builder for '/nix/store/mdwvj7knjfbqwl2500ihxhihbylb5bxd-python3.9-qiling-1.4.1.drv' failed with exit code 1
error: build of '/nix/store/mdwvj7knjfbqwl2500ihxhihbylb5bxd-python3.9-qiling-1.4.1.drv' failed
```
I am puzzled how this slipped past the checks.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `$ nix-build -A python3Packages.qiling`

### Expected behavior
A clear and concise description of what you expected to happen.

### Additional context

I am building on Fedora.

### Notify maintainers
@grahamc @cole-h @jonringer 

### Metadata

 - system: `"x86_64-linux"`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(): `"nixpkgs-21.05pre289536.c58b97674b1"`
 - nixpkgs: `/home/user/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/164892
