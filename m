From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wrapFirefox: move back into $out
Date: Tue, 10 May 2022 11:21:17 +0000
Message-ID: <172323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172323
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/jnr69pl8m1b7a2sgf1lxr3wmydn4ivn1-librewolf-100.0-2.drv' failed with exit code 1;
       last 1 log lines:
       > /nix/store/crpnj8ssz0va2q0p5ibv9i6k6n52gcya-stdenv-linux/setup: line 1470: .tmp.json: Permission denied
       For full logs, run 'nix log /nix/store/jnr69pl8m1b7a2sgf1lxr3wmydn4ivn1-librewolf-100.0-2.drv'.
error: 1 dependencies of derivation '/nix/store/yr7586cjwydr330hnw61zgb05cdnslwz-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h4980r5lv493kjkhg5ivil6pwllssyff-nixos-system-teff-22.05.20220509.2a3aac4.drv' failed to build
$ nix log /nix/store/jnr69pl8m1b7a2sgf1lxr3wmydn4ivn1-librewolf-100.0-2.drv                                                                                                                                                  
/nix/store/crpnj8ssz0va2q0p5ibv9i6k6n52gcya-stdenv-linux/setup: line 1470: .tmp.json: Permission denied
```

Broken by https://github.com/NixOS/nixpkgs/pull/171985. I did look at the code after removing that `cd`, but apparently not close enough.

Built `firefox-bin` with a dummy `extraPoliciesFiles`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/172323
base-commit: 73059602ab1d5e2f0099d7b1808a657b36a5fdc6
