From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] urbit: 0.7.3 -> 1.15
Date: Sun, 01 Jan 2023 01:03:18 +0000
Message-ID: <208483.rc1059693232@nixpkgs.nixlore.dev>
In-Reply-To: <208483.patch.8d95edc2aaf0@nixpkgs.nixlore.dev>
References: <208483@nixpkgs.nixlore.dev> <208483.patch.8d95edc2aaf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208483#discussion_r1059693232
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/urbit/default.nix b/pkgs/misc/urbit/default.nix
> @@ -1,31 +1,70 @@
> [...]
> +    meta.platforms = lib.platforms.linux ++ lib.platforms.darwin;
> +  });
> +  libsigsegv = pkgs.libsigsegv.overrideAttrs (attrs: {
> +    patches = optionalList attrs.patches ++ [
> +      ./libsigsegv/disable-stackvma_fault-linux-arm.patch
> +      ./libsigsegv/disable-stackvma_fault-linux-i386.patch
> +    ];
> +  });

```suggestion

  libsigsegv = pkgs.libsigsegv.overrideAttrs (oldAttrs: {
    patches = oldAttrs.patches or [ ] ++ [
      ./libsigsegv/disable-stackvma_fault-linux-arm.patch
      ./libsigsegv/disable-stackvma_fault-linux-i386.patch
    ];
  });

```
