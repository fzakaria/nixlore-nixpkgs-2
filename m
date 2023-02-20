From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-camera: init at 1.4.8
Date: Mon, 20 Feb 2023 02:38:46 +0000
Message-ID: <216738.rc1111403491@nixpkgs.nixlore.dev>
In-Reply-To: <216738.patch.b21e6f2c5809@nixpkgs.nixlore.dev>
References: <216738@nixpkgs.nixlore.dev> <216738.patch.b21e6f2c5809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216738#discussion_r1111403491
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/apps/deepin-camera/default.nix b/pkgs/desktops/deepin/apps/deepin-camera/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +  patches = [ ./let_libPath_read_LD_LIBRARY_PATH.diff ];
> +
> +  postPatch = ''
> +    substituteInPlace src/CMakeLists.txt \
> +      --replace "/usr/share/libimagevisualresult/filter_cube" "${image-editor}/share/libimagevisualresult/filter_cube" \
> +      --replace "/usr/include/libusb-1.0" "${lib.getDev libusb1}/include/libusb-1.0"
> +    substituteInPlace src/com.deepin.Camera.service \
> +      --replace "/usr/bin/qdbus" "qdbus" \

```suggestion
      --replace "/usr/bin/qdbus" "${lib.getBin qttools}/bin/qdbus" \
```
