From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: expand the steaming pile of unsandboxable tests
Date: Sat, 21 Jan 2023 21:01:55 +0000
Message-ID: <211896.rc1083335307@nixpkgs.nixlore.dev>
In-Reply-To: <211896.patch.c040a98a33b2@nixpkgs.nixlore.dev>
References: <211896@nixpkgs.nixlore.dev> <211896.patch.c040a98a33b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211896#discussion_r1083335307
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libuv/default.nix b/pkgs/development/libraries/libuv/default.nix
> @@ -21,6 +21,9 @@ stdenv.mkDerivation rec {
>        "get_passwd" # passed on NixOS but failed on other Linuxes
>        "tcp_writealot" "udp_multicast_join" "udp_multicast_join6" # times out sometimes
>        "fs_fstat" # https://github.com/libuv/libuv/issues/2235#issuecomment-1012086927
> +
> +      # https://logs.nix.ci/?key=nixos/nixpkgs.209870&attempt_id=0d5c4dad-7738-4204-ad65-25f6ab51a5cf

```suggestion
      # Assertion failed in test/test-tcp-bind6-error.c on line 60: r == UV_EADDRINUSE
      # Assertion failed in test/test-tcp-bind-error.c on line 99: r == UV_EADDRINUSE
```
