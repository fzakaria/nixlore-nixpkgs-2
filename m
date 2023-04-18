From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] opensmalltalk-vm: init at 202206021410
Date: Tue, 18 Apr 2023 14:44:54 +0000
Message-ID: <215158.rc1170149714@nixpkgs.nixlore.dev>
In-Reply-To: <215158.rc1162970199@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev> <215158.rc1162970199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158#discussion_r1170149714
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

🤦🏼 doing exit codes backwards. First time seeing that. We need to add a comment here.
