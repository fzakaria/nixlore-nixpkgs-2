From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmTools.runInLinuxVM: create fd symlinks in /dev
Date: Wed, 08 Dec 2021 15:21:20 +0000
Message-ID: <149493.rc764964761@nixpkgs.nixlore.dev>
In-Reply-To: <149493.patch.9c4c0f89a520@nixpkgs.nixlore.dev>
References: <149493@nixpkgs.nixlore.dev> <149493.patch.9c4c0f89a520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149493#discussion_r764964761
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -90,6 +90,10 @@ rec {
>      done
>  
>      mount -t devtmpfs devtmpfs /dev
> +    ln -s /proc/self/fd /dev/fd

The following devices might be also helpful: `/dev/null`, `/dev/full`, `/dev/random`, `/dev/tty`, `/dev/urandom`, `/dev/zero` and maybe also some filesystems like `/dev/shm`, `/dev/pts`
