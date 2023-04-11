From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] opensmalltalk-vm: init at 202206021410
Date: Tue, 11 Apr 2023 15:10:59 +0000
Message-ID: <215158.rc1162970199@nixpkgs.nixlore.dev>
In-Reply-To: <215158.patch.6d55fa38c981@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev> <215158.patch.6d55fa38c981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158#discussion_r1162970199
X-GitHub-Login: SuperSandro2000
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

This looks weird: we want to abort, if this succeeds?
