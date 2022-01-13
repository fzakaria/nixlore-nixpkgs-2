From: "nixinator" <nixinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: conftest inside of a 'nix builld' is coredumping.
Date: Thu, 13 Jan 2022 21:44:54 +0000
Message-ID: <154938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154938
X-GitHub-Login: nixinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
conftest within build seems to be coredumping.
`Jan 12 21:03:07 bigNIXOS systemd-coredump[646276]: Process 646262 (conftest) of user 30016 dumped core.`


### Steps To Reproduce
Steps to reproduce the behavior:
1. nix build --option substitute false nixpkgs#gettext --rebuild -L
2. journalctl -f 

### Expected behavior
conftest should not be core dumping


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 21.05.20220103.88579ef (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20211006_53e4794`
 - channels(user): `"nixgl, stable-21.05.4709.88579effa7e"`
 - channels(root): `"nixos-21.11pre332093.7fad01d9d5a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154938
