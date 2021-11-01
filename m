From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_polkit:_0.119_=E2=86=92_0.120?=
Date: Mon, 01 Nov 2021 12:32:55 +0000
Message-ID: <143834.c956195330@nixpkgs.nixlore.dev>
In-Reply-To: <143834@nixpkgs.nixlore.dev>
References: <143834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143834#issuecomment-956195330
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs/staging` now fails to build at least:
- `accountsservice`
- `networkmanager`

Both fail in a similar way:

```
$ nix build -f. accountsservice networkmanager -L
...
accountsservice> install flags: install
accountsservice> [0/1] Installing files.
accountsservice> Installation failed due to insufficient permissions.
accountsservice> Attempting to use polkit to gain elevated privileges...
accountsservice> pkexec must be setuid root
accountsservice> FAILED: meson-install
...
networkmanager> Installation failed due to insufficient permissions.
networkmanager> Attempting to use polkit to gain elevated privileges...
networkmanager> pkexec must be setuid root
networkmanager> FAILED: meson-install
```

Bisect points at 527b98a125d381a1f03c2fa8393f80205c6dd052 `polkit: port to Meson`.
