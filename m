From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] platformio: make multi-output
Date: Mon, 17 Apr 2023 04:06:19 +0000
Message-ID: <224175.c1510665970@nixpkgs.nixlore.dev>
In-Reply-To: <224175@nixpkgs.nixlore.dev>
References: <224175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224175#issuecomment-1510665970
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adisbladis I don't think this is quite right.

```
building '/nix/store/j65y0353982ixgbkjsmlzcsd108kk4x6-udev-rules.drv'...
Adding rules for package /nix/store/ydf1qq300kyzg6r416xjmgbyj9hhzayw-platformio-6.1.6-udev
Copying /nix/store/ydf1qq300kyzg6r416xjmgbyj9hhzayw-platformio-6.1.6-udev/lib/udev/rules.d/99-platformio-udev.rules to /nix/store/r6azk8gbqrh7wjizqkvp9v2calwdc1qd-udev-rules/99-platformio-udev.rules
cat: /nix/store/ydf1qq300kyzg6r416xjmgbyj9hhzayw-platformio-6.1.6-udev/lib/udev/rules.d/99-platformio-udev.rules: Is a directory
error: builder for '/nix/store/j65y0353982ixgbkjsmlzcsd108kk4x6-udev-rules.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/rgj7p3016cp6a8d1f444pljj6ppjbvlx-etc.drv' failed to build
```

```
$ exa --tree /nix/store/ydf1qq300kyzg6r416xjmgbyj9hhzayw-platformio-6.1.6-udev/lib/udev/rules.d
/nix/store/ydf1qq300kyzg6r416xjmgbyj9hhzayw-platformio-6.1.6-udev/lib/udev/rules.d
└── 99-platformio-udev.rules
   └── 99-platformio-udev.rules
```
