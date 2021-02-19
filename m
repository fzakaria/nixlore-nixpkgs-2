From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-direnv: 1.2.1 -> 1.2.3
Date: Fri, 19 Feb 2021 10:48:07 +0000
Message-ID: <113586.c781996138@nixpkgs.nixlore.dev>
In-Reply-To: <113586@nixpkgs.nixlore.dev>
References: <113586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113586#issuecomment-781996138
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 This broke `nix-direnv`, the `substituteInPlace` calls do not take `NIX_BIN_PREFIX` into account:

```
/nix/store/jkcl3kn8yjxz1acvwsa2yf3j70ych54y-nix-direnv-1.2.3/share/nix-direnv/direnvrc:145: /nix/store/f5n5swzzlc9hy3i0h6pir359zkclndl2-nix-2.3.10/bin//nix/store/f5n5swzzlc9hy3i0h6pir359zkclndl2-nix-2.3.10/bin/nix-instantiate: Not a directory
```
