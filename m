From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: apache: php segfault on 20.09
Date: Fri, 16 Jul 2021 20:32:30 +0000
Message-ID: <130394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130394
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

**To Reproduce**
Steps to reproduce the behavior:
1. use `services.httpd` to host a wordpress site
2. not sure how to trigger the crash.

**Expected behavior**

**Screenshots**

**Additional context**
```
(gdb) bt full
#0  0x00007f778ecf748b in zend_signal_handler_defer () from /nix/store/s996ghlq3fwnkliym1d0f2ws7cc00jzk-php-with-extensions-7.4.16/modules/libphp7.so
No symbol table info available.
#1  <signal handler called>
No symbol table info available.
#2  0x00007f778f50dfcf in epoll_wait () from /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6
No symbol table info available.
#3  0x00007f778f6860aa in impl_pollset_poll () from /nix/store/j1bhd2zmhrhcg0651l2n8bspi4ha6gvw-apr-1.7.0/lib/libapr-1.so.0
No symbol table info available.
#4  0x00007f778f36b23b in listener_thread () from /nix/store/aahlay78x1yh7z8z3qvisapjnqziyra0-apache-httpd-2.4.48/modules/mod_mpm_event.so
No symbol table info available.
#5  0x00007f778f5fbead in start_thread () from /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libpthread.so.0
No symbol table info available.
#6  0x00007f778f50dcaf in clone () from /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6
No symbol table info available.
```
**Notify maintainers**

cc @lovek323 @peti

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.122, NixOS, 20.09.4393.068984c00e0 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(root): `"nixos-20.09.4393.068984c00e0"`
 - channels(bbigras): `"home-manager-20.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130394
