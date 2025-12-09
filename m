From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flameshot clipboard doesn't work in sway.
Date: Tue, 09 Dec 2025 08:51:44 +0000
Message-ID: <181759.c3631073156@nixpkgs.nixlore.dev>
In-Reply-To: <181759@nixpkgs.nixlore.dev>
References: <181759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181759#issuecomment-3631073156
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/NixOS/nixpkgs/commit/f97875026ab7e727f88644c77ad7df8858681a58, everyone gets the wayland clipboard flag.

Since NixOS 25.11, I cannot copy in GNOME.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8-zen1, NixOS, 25.11 (Xantusia), 25.11.20251202.1aab892`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/nkr0b18rq2fm67mxv5w26sf03p2bbxqb-source`

I have built flameshot including https://github.com/flameshot-org/flameshot/pull/4363 and it fixed the problem. Hopefully in the next update it will get fixed.

For those needing it now:

```nix
pkgs.flameshot.overrideAttrs (oldAttrs: {
  patches = oldAttrs.patches or [ ] ++ [
    (pkgs.fetchpatch {
      url = "https://github.com/flameshot-org/flameshot/pull/4363.patch";
      hash = "sha256-G3uSLIWZ8mOVTgO3EtH8YgUbpMf8Qkuur6pcoM7hrug=";
    })
  ];
})
```
