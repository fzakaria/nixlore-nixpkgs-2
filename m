From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pomotroid: init at 0.13.0
Date: Thu, 28 Oct 2021 16:15:34 +0000
Message-ID: <143401.rc738551223@nixpkgs.nixlore.dev>
In-Reply-To: <143401.rc738547356@nixpkgs.nixlore.dev>
References: <143401@nixpkgs.nixlore.dev> <143401.rc738547356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143401#discussion_r738551223
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pomotroid/default.nix b/pkgs/applications/misc/pomotroid/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/opt/pomotroid $out/share/pomotroid
> +
> +    cp -r ./ $out/opt/pomotroid
> +    mv $out/opt/pomotroid/{locales,resources} $out/share/pomotroid

`/opt` will still have the rest of the application content
```
ls result/opt/pomotroid/
chrome_100_percent.pak*   libffmpeg.so*             LICENSES.chromium.html*   v8_context_snapshot.bin*
chrome_200_percent.pak*   libGLESv2.so*             pomotroid*                vk_swiftshader_icd.json*
chrome-sandbox*           libvk_swiftshader.so*     resources.pak*
icudtl.dat*               libvulkan.so*             snapshot_blob.bin*
libEGL.so*                LICENSE.electron.txt*     swiftshader/
```
