From: "sylv-io" <sylv-io@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel module from package chipsec missing from modprobable dir
Date: Mon, 31 Jul 2023 16:19:25 +0000
Message-ID: <159038.c1658714523@nixpkgs.nixlore.dev>
In-Reply-To: <159038@nixpkgs.nixlore.dev>
References: <159038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159038#issuecomment-1658714523
X-GitHub-Login: sylv-io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @orangecms :wave: 

I had the same problem, so I looked into it.
chipsec has it's own [mechanism to look for the kernel module](
https://github.com/chipsec/chipsec/blob/6cdfd54d6ea3cef558ca761370cdbcf2e9ff906a/chipsec/helper/linux/linuxhelper.py#L133C108-L133C108), which looks for the module in the path `chipsec/helper/linux/chipsec.ko`.

However, the path is [patched in nixpkgs](https://github.com/NixOS/nixpkgs/blob/39ae486d8caecdf1a057ae334381e477b93ebde9/pkgs/tools/security/chipsec/ko-path.diff) to point to `drivers/linux/chipsec.ko` instead.

Since the kernel module only exists in the `pkgs.kernelPackages.chipsec` package, I assume it should be installed instead.

e.g:
```
environment.systemPackages = with pkgs; [
  # chipsec with kernel module
  config.boot.kernelPackages.chipsec
  ...
];
```

But you are right. I don't think this is intuitive, and there is already a related issue: #237803
