From: "noisersup" <noisersup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blkhash: init at 0.7.1
Date: Fri, 10 Feb 2023 01:32:20 +0000
Message-ID: <215551.rc1102187849@nixpkgs.nixlore.dev>
In-Reply-To: <215551.rc1101949048@nixpkgs.nixlore.dev>
References: <215551@nixpkgs.nixlore.dev> <215551.rc1101949048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215551#discussion_r1102187849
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

Oh it seems that I forgot about one dependency...
Fixed by copying the `qemu-nbd` from qemu-utils and checked locally with `pure` flag which clears most of the local environment:

```
$ nix-shell -I nixpkgs=$NIXPKGS -p blkhash --pure --run "blksum ./test"
9fb03d22515ca48e57b578de80bbc1e75d5126dbb2de6db177947c3da3b2276f  ./test
```
