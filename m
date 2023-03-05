From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_testing_bcachefs: 6.1.3-unstable-2023-02-01 -> 6.3.1-unstable-2023-05-02
Date: Sun, 05 Mar 2023 20:57:52 +0000
Message-ID: <219446.rc1125733389@nixpkgs.nixlore.dev>
In-Reply-To: <219446.patch.18b39c49ae51@nixpkgs.nixlore.dev>
References: <219446@nixpkgs.nixlore.dev> <219446.patch.18b39c49ae51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219446#discussion_r1125733389
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
> @@ -59,10 +73,9 @@ stdenv.mkDerivation {
> [...]
>    '';
>  
> -  # this symlink is needed for mount -t bcachefs to work
> +  # this wrap is needed for mount -t bcachefs to work
>    postFixup = ''
> -    ln -s $out/bin/mount.bcachefs.sh $out/bin/mount.bcachefs
> -    wrapProgram $out/bin/mount.bcachefs.sh \
> +    wrapProgram $out/bin/mount.bcachefs \

I moved this back to draft since the tests revealed I need a proper fix for this.
