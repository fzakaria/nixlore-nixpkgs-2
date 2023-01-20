From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: platformio depends on <= starlette 0.21.0, but attempts to build with Nixpkgs's 0.23.0
Date: Fri, 20 Jan 2023 04:30:08 +0000
Message-ID: <211707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211707
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `platformio`

### Build log
```
Executing pipInstallPhase
/build/source/dist /build/source
Processing ./platformio-6.1.5-py3-none-any.whl
Requirement already satisfied: ajsonrpc==1.* in /nix/store/9p9ws2gx11wqc5z0zvifswnx17na52mc-python3.10-ajsonrpc-1.2.0/lib/python3.10/site-packages (from platformio==6.1.5) (1.2.0)
Requirement already satisfied: marshmallow==3.* in /nix/store/61snn19046kbh7ammdjxlhsbajjr316k-python3.10-marshmallow-3.16.0/lib/python3.10/site-packages (from platformio==6.1.5) (3.16.0)
Requirement already satisfied: bottle==0.12.* in /nix/store/n6rz9z3z2ky6pzxj6s043l55yymkvzd4-python3.10-bottle-0.12.23/lib/python3.10/site-packages (from platformio==6.1.5) (0.12.23)
Requirement already satisfied: pyserial==3.5.* in /nix/store/jxzz20a7i2byxh0zqfk0vhh3cx8yafcz-python3.10-pyserial-3.5/lib/python3.10/site-packages (from platformio==6.1.5) (3.5)
Requirement already satisfied: click<9,>=8.0.4 in /nix/store/whih1qwwfq8a4zyzx2kdnpjvwdr9b83k-python3.10-click-8.1.3/lib/python3.10/site-packages (from platformio==6.1.5) (8.1.3)
Requirement already satisfied: semantic-version==2.10.* in /nix/store/c0rzd0dim0i5j4g6jpa5hjhajacy5g2m-python3.10-semantic-version-2.10.0/lib/python3.10/site-packages (from platformio==6.1.5) (2.10.0)
ERROR: Could not find a version that satisfies the requirement starlette<=0.21,>=0.19.1 (from platformio) (from versions: none)
ERROR: No matching distribution found for starlette<=0.21,>=0.19.1

error: builder for '/nix/store/gfbrpq67jyw8gfz5288rs3f12w7v0dx3-platformio-6.1.5.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/dqzgjy56m0kbda2zf7rqbb6v537gdxyx-platformio-usr-target.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jzmwgkna6daw1czdzxfkb0hk3dp4kjg0-platformio-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3n8l3q1p3bhryfbqw0651dw4rpj7n6i6-platformio-init.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cjfsdl2ywkhzsg82clr6p95rim6rcd51-platformio.drv' failed to build
```
### Additional context
The platformio `develop` branch supports Starlette 0.23.0.
Not much changed between 0.21.0 and 0.23.0 either. The latest version may just work with 0.23.0 if setup.py is patched.

On another note:
This issue could be worked around immediately by overriding Starlette with an older version, but it's not possible to override the `platformio` derivation used in the FHS  from `core.nix`. It'd be great if there was a way to modify the derivation used in the FHS.

### Notify maintainers
@mogorman

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.86, NixOS, 23.05 (Stoat), 23.05pre443927.6dccdc45851`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211707
