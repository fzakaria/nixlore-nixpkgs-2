From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_testing_bcachefs: 6.1.3-unstable-2023-02-01 -> 6.3.1-unstable-2023-05-02
Date: Sat, 13 May 2023 06:34:54 +0000
Message-ID: <219446.rc1192934039@nixpkgs.nixlore.dev>
In-Reply-To: <219446.patch.18b39c49ae51@nixpkgs.nixlore.dev>
References: <219446@nixpkgs.nixlore.dev> <219446.patch.18b39c49ae51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219446#discussion_r1192934039
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
> @@ -59,11 +75,10 @@ stdenv.mkDerivation {
> [...]
> -  # this symlink is needed for mount -t bcachefs to work
> +  # this wrap is needed for mount -t bcachefs to work
>    postFixup = ''
> -    ln -s $out/bin/mount.bcachefs.sh $out/bin/mount.bcachefs
> -    wrapProgram $out/bin/mount.bcachefs.sh \
> -      --prefix PATH : ${lib.makeBinPath [ getopt util-linux ]}
> +    wrapProgram $out/bin/mount.bcachefs \
> +      --prefix PATH : ${lib.makeBinPath [ coreutils getopt util-linux ]}

getopt util-linux are gone
