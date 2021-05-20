From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/iso-image: Use fixed-order mcopy instead of file globbing
Date: Thu, 20 May 2021 21:03:16 +0000
Message-ID: <119657.r664894553@nixpkgs.nixlore.dev>
In-Reply-To: <119657@nixpkgs.nixlore.dev>
References: <119657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119657#pullrequestreview-664894553
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM!

```bash
$ sha256sum $(readlink -f result)/iso/nixos-21.05pre-git-x86_64-linux.iso
10b295f5126f990133cd97879d59c75354a8b86c912c77d0475c9c3ce8287ef8  /nix/store/avs706g4s16c7x0m3c2z99ix6l6v1l6a-nixos-21.05pre-git-x86_64-linux.iso/iso/nixos-21.05pre-git-x86_64-linux.iso
```

I've tried these tests to be sure that this change doesn't break anything like https://github.com/NixOS/nixpkgs/pull/57559 did:

- [X] `nixosTests.boot.biosCdrom`
- [X] `nixosTests.boot.biosUsb`
- [X] `nixosTests.boot.uefiCdrom`
- [X] `nixosTests.boot.uefiUsb`

cc @Ekleog

Reviewed-by: misuzu <misuzu@users.noreply.github.com>
