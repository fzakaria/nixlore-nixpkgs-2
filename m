From: "syncom" <syncom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/iso-image: Use fixed-order mcopy instead of file globbing
Date: Mon, 17 May 2021 23:34:13 +0000
Message-ID: <119657.c842711757@nixpkgs.nixlore.dev>
In-Reply-To: <119657@nixpkgs.nixlore.dev>
References: <119657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119657#issuecomment-842711757
X-GitHub-Login: syncom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The squashed commit and force push changed the fixed commit SHA in https://github.com/syncom/nixpkgs.git, as well as the sha256sum digest for the final artifact. I've updated the [instructions](https://github.com/syncom/custom_nixos_iso/blob/59e4cb7631e72dd8881d1f596397290f839450a8/README.md) to reflect the values. I tried the steps in the updated instructions, and got the following result on two different machines.

```
$ readlink -f result
/nix/store/zpiscj1x68asg55zc9gbl2x5kz4hrg9a-nixos-21.05pre-git-x86_64-linux.iso
$ sha256sum result/iso/nixos-21.05pre-git-x86_64-linux.iso
280e7ca8091744cebc38b49e69935f9c25b3e5fb7326eaedf0a21daf4736f445  result/iso/nixos-21.05pre-git-x86_64-linux.iso
```

Note that the nix store hash is the same as yours, but the sha256 digest is different. I wonder if it's because we used a different snapshot of either of the two repos (nixpkgs, custom_nixos_iso). I can't really tell.
