From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: n8n: fails to start on aarch64
Date: Sat, 17 Apr 2021 05:52:41 +0000
Message-ID: <119687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119687
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Wanted to try out n8n on a Raspberry Pi 4 running latest nixos-unstable, so I enabled it with no specific startup configuration, and it exits with the following error:
```
Apr 17 17:34:28 media n8n[447342]: #
Apr 17 17:34:28 media n8n[447342]: # Fatal error in , line 0
Apr 17 17:34:28 media n8n[447342]: # Check failed: reservation_.SetPermissions(protect_start, protect_size, permission).
Apr 17 17:34:28 media n8n[447342]: #
Apr 17 17:34:28 media n8n[447342]: #
Apr 17 17:34:28 media n8n[447342]: #
Apr 17 17:34:28 media n8n[447342]: #FailureMessage Object: 0x7fc9955fd8
Apr 17 17:34:28 media n8n[447342]:  1: 0x9f42d8  [/nix/store/way40gr84vrk7plfm1kq9zabdjmc0jnm-nodejs-14.16.1/bin/node]
Apr 17 17:34:28 media n8n[447342]:  2: 0x1469b34 V8_Fatal(char const*, ...) [/nix/store/way40gr84vrk7plfm1kq9zabdjmc0jnm-nodejs-14.16.1/bin/node]
Apr 17 17:34:28 media n8n[447342]:  3: 0xd03d04  [/nix/store/way40gr84vrk7plfm1kq9zabdjmc0jnm-nodejs-14.16.1/bin/node]
Apr 17 17:34:28 media n8n[447342]:  4: 0xd26cd0 v8::internal::PagedSpace::SetReadAndExecutable() [/nix/store/way40gr84vrk7plfm1kq9zabdjmc0jnm-nodejs-14.16.1/bin/node]
Apr 17 17:34:28 media n8n[447342]:  5: 0xc55664 v8::internal::Isolate::Init(v8::internal::ReadOnlyDeserializer*, v8::internal::StartupDeserializer*) [/nix/store/way40gr84vrk7plfm1kq9zabdjmc0jnm-nodejs-14>
Apr 17 17:34:28 media n8n[447342]:  6: 0x105997c  [/nix/store/way40gr84vrk7plfm1kq9zabdjmc0jnm-nodejs-14.16.1/bin/node]
Apr 17 17:34:28 media n8n[447342]:  7: 0xb2bf3c v8::Isolate::Initialize(v8::Isolate*, v8::Isolate::CreateParams const&) [/nix/store/way40gr84vrk7plfm1kq9zabdjmc0jnm-nodejs-14.16.1/bin/node]
Apr 17 17:34:28 media n8n[447342]:  8: 0x9c6e84 node::NodeMainInstance::NodeMainInstance(v8::Isolate::CreateParams*, uv_loop_s*, node::MultiIsolatePlatform*, std::vector<std::__cxx11::basic_string<char, >
Apr 17 17:34:28 media n8n[447342]:  9: 0x955088 node::Start(int, char**) [/nix/store/way40gr84vrk7plfm1kq9zabdjmc0jnm-nodejs-14.16.1/bin/node]
Apr 17 17:34:28 media n8n[447342]: 10: 0x7fa2ab97f0 __libc_start_main [/nix/store/al61kv9rp0rriqdfczyby59an2ax7xyz-glibc-2.32-40/lib/libc.so.6]
Apr 17 17:34:28 media n8n[447342]: 11: 0x8ebe78 _start [/nix/store/way40gr84vrk7plfm1kq9zabdjmc0jnm-nodejs-14.16.1/bin/node]
Apr 17 17:34:28 media systemd[1]: n8n.service: Main process exited, code=dumped, status=5/TRAP
```
I don't see any corresponding issues in github.

**To Reproduce**
Steps to reproduce the behavior:
1. aarch64 machine, nixos-unstable
2. `services.n8n.enable = true`
3. `nixos-rebuild switch`
4. `journalctl -u n8n`

**Expected behavior**

Successful startup and accessible by web interface.

**Screenshots**

**Notify maintainers**

@freezeboy, @arjunv27

**Metadata**

 - system: `"aarch64-linux"`
 - host os: `Linux 5.4.79, NixOS, 21.05pre282432.311ceed827f (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.05pre282432.311ceed827f"`
 - channels(steve): `""`
 - channels(nixos): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - n8n
# a list of nixos modules affected by the problem
module:
 - n8n
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119687
