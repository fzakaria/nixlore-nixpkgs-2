From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_zen: enable bfq io scheduler
Date: Sun, 20 Sep 2020 15:28:58 +0000
Message-ID: <97409.r492202162@nixpkgs.nixlore.dev>
In-Reply-To: <97409@nixpkgs.nixlore.dev>
References: <97409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97409#pullrequestreview-492202162
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

BFQ should be available on all kernels, we even enable it as a module on all kernels >=4.12 by default:

```
$ sudo modprobe bfq
$ lsmod bfq
bfq                    86016  0
```

https://github.com/NixOS/nixpkgs/blob/a28068a992d3da5156d5594d50fb8ad2444f18b5/pkgs/os-specific/linux/kernel/common-config.nix#L100

It was added in ff348f4b6dc3e3c95370489d002ba7b7a04ae7d3; @gnidorah was/is there a reason to keep it a module?
