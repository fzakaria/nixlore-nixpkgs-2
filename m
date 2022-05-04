From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Wed, 04 May 2022 21:00:44 +0000
Message-ID: <169296.rc865382138@nixpkgs.nixlore.dev>
In-Reply-To: <169296.patch.5baa20d7c8bd@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev> <169296.patch.5baa20d7c8bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#discussion_r865382138
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
> @@ -0,0 +1,335 @@
> [...]
> +  NIX_CFLAGS_COMPILE = "-fpermissive";
> +
> +  patches = [(fetchpatch {
> +    url = "https://code.qt.io/cgit/qt/qtwebengine-chromium.git/patch/?id=75f0f4eb";
> +    stripLen = 1;
> +    extraPrefix = "src/3rdparty/";
> +    sha256 = "sha256-3aMcVXJg+v+UbsSO27g6MA6/uVkWUxyQsMD1EzlzXDs=";
> +  })];

```suggestion
  patches = [
    (fetchpatch {
      url = "https://code.qt.io/cgit/qt/qtwebengine-chromium.git/patch/?id=75f0f4eb";
      stripLen = 1;
      extraPrefix = "src/3rdparty/";
      sha256 = "sha256-3aMcVXJg+v+UbsSO27g6MA6/uVkWUxyQsMD1EzlzXDs=";
    })
  ];
```
