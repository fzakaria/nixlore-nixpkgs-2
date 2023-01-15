From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/ntfy-sh: Nixos test is failing
Date: Sun, 15 Jan 2023 14:56:04 +0000
Message-ID: <210926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210926
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

NixOS test for the ntfy-sh module is failling. 

```console
curl: (7) Failed to connect to localhost port 80 after 161 ms: Couldn't connect to server
```

I suspect that in some cases the curl command in performed before ntfy-sh is actually listening on port 80. Failure looks non-deterministic, meaning there is probably a race between ntfy-sh and the test.

### Steps To Reproduce

```console
nix-build nixos/tests/ntfy-sh.nix
```

### Notify maintainers

Ping @Tom-Hubrecht 

### Metadata

```console
- system: `"x86_64-linux"`
 - host os: `Linux 5.15.86, NixOS, 22.11 (Raccoon), 22.11.20230113.e285dd0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - nixpkgs: `/nix/store/rbasp0xlgysa4i8wxfj9lcdcdhldlbnn-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210926
