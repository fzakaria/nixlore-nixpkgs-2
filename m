From: "nirs" <nirs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blkhash: init at 0.7.1
Date: Sat, 11 Feb 2023 19:08:52 +0000
Message-ID: <215551.rc1103681796@nixpkgs.nixlore.dev>
In-Reply-To: <215551.rc1101949048@nixpkgs.nixlore.dev>
References: <215551@nixpkgs.nixlore.dev> <215551.rc1101949048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215551#discussion_r1103681796
X-GitHub-Login: nirs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/blkhash/default.nix b/pkgs/development/libraries/blkhash/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Block based hash optimized for disk images";
> +    homepage = "https://gitlab.com/nirs/blkhash";
> +    license = licenses.lgpl21Plus;
> +    maintainers = with maintainers; [ noisersup ];
> +    platforms = platforms.linux;
> +  };

qemu-nbd is need by blksum, not for user. Users can install qemu-utils if needed, so I don't think this is an issue.

However enabling the build for macOS does not work. I suggest to keep it simple and start with Linux. macOS support can be added later.
