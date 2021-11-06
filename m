From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egl-wayland: 1.1.7 -> 1.1.9
Date: Sat, 06 Nov 2021 00:42:12 +0000
Message-ID: <138180.c962294578@nixpkgs.nixlore.dev>
In-Reply-To: <138180@nixpkgs.nixlore.dev>
References: <138180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138180#issuecomment-962294578
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens, I have been using the version bump for a whole day without issues on NixOS Linux 5.15 (/w nvidia dirivers version 495.44); those issues reported could have been caused by any other factors like nvidia driver versions or toolchain used to compile.

Also, Wayland /w Nvidia is experimental and disabled by default. To use wayland on gdm /w nvidia for example one must set this config:

```
      displayManager.gdm = {
        enable = true;
        nvidiaWayland = true;
      };
```

I think this can be safely merged and would be a net gain on experience.
