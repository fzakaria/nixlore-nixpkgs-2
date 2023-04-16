From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] opensmalltalk-vm: init at 202206021410
Date: Sun, 16 Apr 2023 15:16:21 +0000
Message-ID: <215158.rc1167962533@nixpkgs.nixlore.dev>
In-Reply-To: <215158.rc1162970199@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev> <215158.rc1162970199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158#discussion_r1167962533
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/opensmalltalk-vm/build-vm.nix b/pkgs/development/compilers/opensmalltalk-vm/build-vm.nix
> @@ -0,0 +1,128 @@
> [...]
> +      substituteInPlace ./platforms/unix/config/configure \
> +        --replace "/usr/bin/file" "file" \
> +        --replace "/usr/bin/pkg-config" "pkg-config" \
> +    '';
> +
> +  preConfigure = ''
> +    cd building/${platformDir}/${vmName}/build
> +    ../../../../scripts/checkSCCSversion && exit 1

Yeah it's kind of strange but that's how they [wrote](https://github.com/OpenSmalltalk/opensmalltalk-vm/blob/202206021410/scripts/checkSCCSversion) it: they use it in their `mvm` scripts like this (for [eg](https://github.com/OpenSmalltalk/opensmalltalk-vm/blob/202206021410/building/linux64ARMv8/squeak.cog.spur/build/mvm#L14)):
```bash
if ../../../../scripts/checkSCCSversion ; then exit 1; fi
```
