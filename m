From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libptytty: fix cross compilation, musl (dynamic), static
Date: Tue, 07 Feb 2023 12:14:07 +0000
Message-ID: <214929.rc1098581105@nixpkgs.nixlore.dev>
In-Reply-To: <214929.rc1098094241@nixpkgs.nixlore.dev>
References: <214929@nixpkgs.nixlore.dev> <214929.rc1098094241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214929#discussion_r1098581105
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libptytty/default.nix b/pkgs/development/libraries/libptytty/default.nix
> @@ -4,6 +4,8 @@
>  , cmake
>  }:
>  
> +let isCross = stdenv.hostPlatform.system != stdenv.buildPlatform.system; in

According to https://github.com/yusiwen/libptytty/issues/2. TTY_GID_SUPPORT is tested by TRY_RUN, maybe `canExecute` is a more proper condition.
