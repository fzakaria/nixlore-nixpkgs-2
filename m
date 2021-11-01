From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: make sure that src/version actually refer to the declaring file
Date: Mon, 01 Nov 2021 09:16:04 +0000
Message-ID: <143234.rc740059731@nixpkgs.nixlore.dev>
In-Reply-To: <143234.rc738786303@nixpkgs.nixlore.dev>
References: <143234@nixpkgs.nixlore.dev> <143234.rc738786303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143234#discussion_r740059731
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -70,6 +70,18 @@
>  assert stdenv.isLinux;
>  
>  let
> +  # Dirty hack to make sure that `version` & `src` have

So these paragraphs are not related?
```
  # Dirty hack to make sure that `version` & `src` have
  # `<nixpkgs/pkgs/os-specific/linux/kernel/linux-x.y.nix>` as position
  # when using `builtins.unsafeGetAttrPos`.
  #
  # This is to make sure that ofborg actually detects changes in the kernel derivation
  # and pings all maintainers.
```
