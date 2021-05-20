From: "syncom" <syncom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/iso-image: Use fixed-order mcopy instead of file globbing
Date: Thu, 20 May 2021 17:35:26 +0000
Message-ID: <119657.c845319845@nixpkgs.nixlore.dev>
In-Reply-To: <119657@nixpkgs.nixlore.dev>
References: <119657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119657#issuecomment-845319845
X-GitHub-Login: syncom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested [the same steps](https://github.com/syncom/custom_nixos_iso/blob/59e4cb7631e72dd8881d1f596397290f839450a8/README.md) on a NixOS VM (with the image corresponding to https://releases.nixos.org/nixos/20.09/nixos-20.09.4154.33824cdf8e4/nixos-20.09.4154.33824cdf8e4-x86_64-linux.ova.sha256). I got the same sha256sum value as yours.

```
[demo@nixos:~/custom_nixos_iso]$ uname -a
Linux nixos 5.4.119 #1-NixOS SMP Fri May 14 07:44:33 UTC 2021 x86_64 GNU/Linux

[demo@nixos:~/custom_nixos_iso]$ sha256sum $(readlink -f result)/iso/nixos-21.05pre-git-x86_64-linux.iso
280e7ca8091744cebc38b49e69935f9c25b3e5fb7326eaedf0a21daf4736f445  /nix/store/zpiscj1x68asg55zc9gbl2x5kz4hrg9a-nixos-21.05pre-git-x86_64-linux.iso/iso/nixos-21.05pre-git-x86_64-linux.iso
```

In the build log, I saw
```
Usage size: 20021499
Image size: 23068672
```

Therefore, it seems that the ISO builds in the steps are deterministic on nixOS, and on Ubuntu (but not across distros).

I will push a commit soon for the aforementioned workaround. It should produce the same sha256sum value for an ISO built across a NixOS and a Ubuntu (as I have tested locally).
