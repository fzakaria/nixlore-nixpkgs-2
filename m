From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_fxload:_updated_to_newer_version_from_libusb1?= =?utf-8?q?=E2=80=99s_examples?=
Date: Mon, 02 Jan 2023 17:40:56 +0000
Message-ID: <208253.rc1060144814@nixpkgs.nixlore.dev>
In-Reply-To: <208253.patch.e13ee020d262@nixpkgs.nixlore.dev>
References: <208253@nixpkgs.nixlore.dev> <208253.patch.e13ee020d262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208253#discussion_r1060144814
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fxload/default.nix b/pkgs/os-specific/linux/fxload/default.nix
> @@ -1,37 +1,30 @@
> [...]
> -  preBuild = ''
> -    substituteInPlace Makefile --replace /usr /
> -    makeFlagsArray=(INSTALL=install prefix=$out)
> -  '';
> -
> -  preInstall = ''
> +  # fxload binary exist inside the `examples/bin` directory of `libusb1`
> +  preFixup = ''

Why not 
```suggestion
  postFixup = ''
```

?
