From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bluetooth low energy devices stopped working on newer linux kernels (6.4)
Date: Sat, 08 Jul 2023 16:58:56 +0000
Message-ID: <242313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242313
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

For a while not I cannot pair any bluetooth keyboards anymore, the keyboards have been confirmed to work fine by connecting to another central device.

### Steps To Reproduce

- nixos version is 23.05
- try to connect via `bluetoothctl`
  - `scan on`
  - `scan off`
  - `agent on`
  - `default-agent`
  - `connect <MAC address>`
  - tries to connect and pair but then immediately aborts

### Expected behavior

the keyboard connects and pairs fine

### Screenshots

![image](https://github.com/NixOS/nixpkgs/assets/40720523/3b0b3917-4bcf-45c3-a389-ca83bc1f72dc)

### Additional context

- everything to do with bluetooth has been incredibly unstable, stuff randomly stops working, there are hard to reproduce bugs and failures all over the place, the tooling is not well documented and so on. I know this is not a NixOS issue per se but it would be nice if we could do something about it. If anybody had any input on how other Linux distribution deal with bluetooth stacks to be stable and nice to use, that would be really awesome.

- My entire configuration can be found at https://git.sr.ht/~mangoiv/dotfiles/tree/dad63d0984033c7a9e55b107848359420353ce37

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.1-zen1, NixOS, 23.11 (Tapir), 23.11.20230706.3c74875`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix Super) 2.14.0pre20230128_792d83f`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242313
