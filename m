From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Mon, 08 Jun 2020 18:35:30 +0000
Message-ID: <89388.c640800305@nixpkgs.nixlore.dev>
In-Reply-To: <89388@nixpkgs.nixlore.dev>
References: <89388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89388#issuecomment-640800305
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking into it, there are issues still, but they are leafy, and less problematic, I guess they can be handled on then next cycle.

`perlNetDBus` and `bcache-tools`:

 * `pkgsCross.aarch64-multiplatform.perlPackages.NetDBus`

```
cannot run pkg-config to check dbus version at Makefile.PL line 8.
```

 * `pkgsCross.aarch64-multiplatform.bcache-tools`

```
/nix/store/n313xks5ym0s0a5v8a5285rmnmvy6ms9-bash-4.4-p23/bin/bash: pkg-config: command not found
```

Both issues seem to be related to the pkg-config change. I think the change may require some good documentation work as I fear many upstream packages are doing *maybe the wrong thing*. I say documentation, I mean it could be upstream pkg-config documentation explaining it, it even would be better, but the goal is to have some solid piece of evidence to point to when providing upstream patches.
