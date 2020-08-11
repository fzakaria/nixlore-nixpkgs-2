From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Tue, 11 Aug 2020 09:15:06 +0000
Message-ID: <94679.c671830974@nixpkgs.nixlore.dev>
In-Reply-To: <94679@nixpkgs.nixlore.dev>
References: <94679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94679#issuecomment-671830974
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This currently break assembling the initrd:

```
output '/nix/store/1jrw092qwwgw5wkf4sqf3qmn9f2y7jbl-extra-utils' is not allowed to refer to the following paths:
  /nix/store/v589pqjhvxrj73g3r0xb41yr84z5pwb7-gcc-9.3.0-lib
```

(reproducible by running any nixos test)

`libudev.so` (coming from `${systemd.lib}`) seems to have gotten a reference to gcc-9.3.0-lib - I don't know yet what introduced it.
