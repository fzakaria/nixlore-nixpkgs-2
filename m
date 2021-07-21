From: "RRvW" <RRvW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libsigrokdecode fails to find Nix python3, falls back to non-nix python
Date: Wed, 21 Jul 2021 11:42:02 +0000
Message-ID: <130927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130927
X-GitHub-Login: RRvW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When running Pulseview from Nix, it is missing some decoders, notably uart. Looking a the stdout output, the following printed for a bunch of decoders
```
srd: ModuleNotFoundError: Failed to load decoder <decoder>: import by name failed: No module named 'math'
```which is weird, since the "math" module is part of the Python stdlib. With strace, I found the following:
```
pulseview.log.990731:openat(AT_FDCWD, "/nix/store/6cfajs6lsy9b4wxp3jvyyl1g5x2pjmpr-python3-3.8.9/lib/libpython3.8.so.1.0", O_RDONLY|O_CLOEXEC) = 6
pulseview.log.990731:stat("/nix/store/xmxgxig6zxrixicc7905ssgb4yc3lysa-bash-interactive-4.4-p23/bin/python3", 0x7ffd4ffcdb10) = -1 ENOENT (No such file or directory)
<SNIP: here some more /nix/ paths are tried for /bin/python3>
pulseview.log.990731:stat("/home/user/.nix-profile/bin/python3", 0x7ffd4ffcdb10) = -1 ENOENT (No such file or directory)
pulseview.log.990731:stat("/nix/var/nix/profiles/default/bin/python3", 0x7ffd4ffcdb10) = -1 ENOENT (No such file or directory)
pulseview.log.990731:stat("/usr/local/sbin/python3", 0x7ffd4ffcdb10) = -1 ENOENT (No such file or directory)
pulseview.log.990731:stat("/usr/local/bin/python3", 0x7ffd4ffcdb10) = -1 ENOENT (No such file or directory)
pulseview.log.990731:stat("/usr/sbin/python3", 0x7ffd4ffcdb10) = -1 ENOENT (No such file or directory)
pulseview.log.990731:stat("/usr/bin/python3", {st_mode=S_IFREG|0755, st_size=5490352, ...}) = 0
```
It tries to find the first available python executable, and since I don't have it in my .nix-profile, it falls back to my non-Nix system `python3`. Then all the imports fail.
As a workaround, installing `python3` with nix-env resolves the problem

**To Reproduce**
Steps to reproduce the behavior:
1. Remove python from nix-env: `nix-env -e python3`
2. Run pulseview: `nix-shell -p pulseview --run pulseview`
3. Observe import failures and missing decoders

**Expected behavior**
No import failures

**Notify maintainers**
@bjornfor

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-77-generic, Ubuntu, 20.04.2 LTS (Focal Fossa)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.14`
 - channels(user): `"home-manager, nixpkgs-21.11pre300649.3e0ce8c5d47"`
 - channels(root): `"nixpkgs-21.11pre301805.dac74fead87"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130927
