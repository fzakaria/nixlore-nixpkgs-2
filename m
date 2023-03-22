From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6.qtbase: add patch to fix handling of variable fonts
Date: Wed, 22 Mar 2023 05:19:04 +0000
Message-ID: <222311.rc1144238893@nixpkgs.nixlore.dev>
In-Reply-To: <222311.patch.f4385d6010a6@nixpkgs.nixlore.dev>
References: <222311@nixpkgs.nixlore.dev> <222311.patch.f4385d6010a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222311#discussion_r1144238893
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/noto-fonts-cjk-qt-default-weight.nix b/nixos/tests/noto-fonts-cjk-qt-default-weight.nix
> @@ -0,0 +1,31 @@
> [...]
> +      } ''
> +        from PyQt6.QtWidgets import QApplication
> +        from PyQt6.QtGui import QFont, QRawFont
> +
> +        app = QApplication([])
> +        f = QRawFont.fromFont(QFont("Noto Sans CJK SC", 20))
> +
> +        assert f.styleName() == "Regular"

```suggestion
        assert f.styleName() == "Regular", f.styleName()
```

So that it can print the value got when the assertion fails.
