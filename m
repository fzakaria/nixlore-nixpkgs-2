From: "neumantm" <neumantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox on nixos-21-05: Tabs immediatly crash
Date: Fri, 11 Jun 2021 14:27:53 +0000
Message-ID: <126602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126602
X-GitHub-Login: neumantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After upgrading to nixos-21-05 I have the following problem:
When I start firefox it starts but each tab I open immediately crashes.
I tried with a completely fresh profile, so no plugins or custom settings interfere: Same problem
The only thing I found to work is the Troubleshoot Mode of firefox.

**To Reproduce**
Steps to reproduce the behavior:
1. Update to current nixos-21-05
2. Install firefox:
```
environment.systemPackages = with pkgs; [
    # Browsers
    chromium
    firefox
    ...
]
 ```
3. Start firefox
4. Open a tab with any URL/searchterm/even an empty tab

**Expected behavior**
The tab should not crash

**Screenshots**
![image](https://user-images.githubusercontent.com/27770422/121701373-1e48df80-cad1-11eb-83fb-3f7d5f3c95e6.png)

**Additional context**
Output when starting firefox from terminal:
```
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
IPDL protocol error: Error deserializing 'SharedMemoryHandle[]'
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
IPDL protocol error: Error deserializing 'SharedMemoryHandle[]'
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
IPDL protocol error: Error deserializing 'SharedMemoryHandle[]'
JavaScript warning: resource://gre/modules/Troubleshoot.jsm, line 692: WebGL context was lost.
JavaScript warning: resource://gre/modules/Troubleshoot.jsm, line 692: WebGL context was lost.
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
[Parent 5897, Main Thread] WARNING: Too many file descriptors for one message!: file /build/firefox-89.0/ipc/chromium/src/chrome/common/ipc_message_utils.h:414
IPDL protocol error: Error deserializing 'SharedMemoryHandle[]'
...
```

**Notify maintainers**
@lovesegfault 
@mweinelt 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.42, NixOS, 21.05.906.cedcf2565c6 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.05.906.cedcf2565c6, nixos-unstable-21.11pre294109.fbfb79400a0"`
 - channels(tim): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126602
