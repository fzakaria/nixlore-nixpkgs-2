From: "noisersup" <noisersup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blkhash: init at 0.7.1
Date: Sat, 11 Feb 2023 21:28:38 +0000
Message-ID: <215551.rc1103699594@nixpkgs.nixlore.dev>
In-Reply-To: <215551.rc1101949048@nixpkgs.nixlore.dev>
References: <215551@nixpkgs.nixlore.dev> <215551.rc1101949048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215551#discussion_r1103699594
X-GitHub-Login: noisersup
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

> qemu-nbd is need by blksum, not for user. Users can install qemu-utils if needed, so I don't think this is an issue.

That's why we use `wrapProgram` so `qemu-nbd` is only accessible for blksum, am I missing something?
