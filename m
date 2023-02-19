From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build environment variables size reaching ARG_MAX limit on musl
Date: Sun, 19 Feb 2023 13:52:27 +0000
Message-ID: <217075.c1435995041@nixpkgs.nixlore.dev>
In-Reply-To: <217075@nixpkgs.nixlore.dev>
References: <217075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217075#issuecomment-1435995041
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

structuredAttrs is a good hint, thanks! However currently seems to be not ready. NIX_CFLAGS_COMPILE is not correctly set with structuredAttrs, thus the build fails.

As a workaround, I have added these to my overlay:

```
  tdesktop = prev.tdesktop.overrideAttrs (oldAttrs: {
    # env variables get too big (>128K)
    preFixup = ''
      unset QT_ADDITIONAL_PACKAGES_PREFIX_PATH
      unset CMAKE_INCLUDE_PATH
      unset NIX_CFLAGS_COMPILE
    '';
  });

  libreoffice-fresh = prev.libreoffice-fresh.override {
    libreoffice = prev.libreoffice-fresh.libreoffice.overrideAttrs (oldAttrs: {
      [...]
      # env variables get too big (>128K)
      prePatch = ''
        unset postUnpack
      '' + (oldAttrs.prePatch or "");
    });
  };


```
