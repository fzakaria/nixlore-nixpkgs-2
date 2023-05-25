From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ios-webkit-debug-proxy: init at 1.9.0
Date: Thu, 25 May 2023 20:25:55 +0000
Message-ID: <232212.rc1205972401@nixpkgs.nixlore.dev>
In-Reply-To: <232212.patch.2529f1cf0a59@nixpkgs.nixlore.dev>
References: <232212@nixpkgs.nixlore.dev> <232212.patch.2529f1cf0a59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232212#discussion_r1205972401
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/ios-webkit-debug-proxy/default.nix b/pkgs/development/mobile/ios-webkit-debug-proxy/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  ];
> +
> +  outputs = [ "dev" "out" ];
> +
> +  nativeBuildInputs = [ autoconf automake libtool pkg-config ];
> +  buildInputs = [ libimobiledevice libusb1 libplist openssl ];
> +
> +  preConfigure = "NOCONFIGURE=1 ./autogen.sh";

```suggestion
  preConfigure = ''
    NOCONFIGURE=1 ./autogen.sh
  '';
```
