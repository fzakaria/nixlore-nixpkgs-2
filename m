From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lomiri.lomiri-ui-toolkit: init at 1.3.5011
Date: Sun, 15 Oct 2023 10:17:26 +0000
Message-ID: <241717.rc1359848423@nixpkgs.nixlore.dev>
In-Reply-To: <241717.rc1359847641@nixpkgs.nixlore.dev>
References: <241717@nixpkgs.nixlore.dev> <241717.rc1359847641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241717#discussion_r1359848423
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix b/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
> @@ -0,0 +1,337 @@
> [...]
> +      "tst_pagestack.DEPRECATED_TOOLBAR.11.qml"
> +    ]}; do
> +      sed -i -e "/EXCEPTIONS=/a '$unexpectedWarningTest' \\" tests/checkresults.sh
> +    done
> +  '';
> +
> +  # With strictDeps, QMake only picks up Qt dependencies from nativeBuildInputs
> +  strictDeps = false;

`qmake` fails to pick up Qt modules from `buildInputs` if this is on, requiring them to be placed into `nativeBuildInputs` as well. Which is nonsense :upside_down_face:

```
Project ERROR: Unknown module(s) in QT: organizer systeminfo systeminfo-private
```

I generally prefer to turn on `strictDeps` in my packages. Explicit off is here so I don't think I forgot about it & turn it on by accident.
