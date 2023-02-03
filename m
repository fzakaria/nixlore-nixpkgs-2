From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: don't leak the kernel reference into nvidia-settings
Date: Fri, 03 Feb 2023 13:05:48 +0000
Message-ID: <214364.c1415845546@nixpkgs.nixlore.dev>
In-Reply-To: <214364@nixpkgs.nixlore.dev>
References: <214364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214364#issuecomment-1415845546
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before:

```
nixpkgs master  
❯ nix why-depends --derivation '.#mangohud' '.#linux_5_15'
/nix/store/xib7lqqxbiazipwg63gaa6pqv7md2ik7-mangohud-0.6.8.drv
└───/nix/store/nm2yv5y560jyasi5kgxkhdr61vlii9w6-libXNVCtrl-525.85.05.drv
    └───/nix/store/5nxvgwr99n2v1aw0dpvsbdq8nn8big3v-linux-5.15.91.drv
```

After:

```
nixpkgs nvidia-kernel-deps-leak
❯ nix why-depends --derivation '.#mangohud' '.#linux_5_15'
'git+file:///home/k900/nixpkgs#mangohud' does not depend on 'git+file:///home/k900/nixpkgs#linux_5_15'
```
