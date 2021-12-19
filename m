From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nheko: add identicons support
Date: Sun, 19 Dec 2021 01:04:35 +0000
Message-ID: <150487.rc771882381@nixpkgs.nixlore.dev>
In-Reply-To: <150487.rc768011991@nixpkgs.nixlore.dev>
References: <150487@nixpkgs.nixlore.dev> <150487.rc768011991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150487#discussion_r771882381
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-jdenticon/default.nix b/pkgs/development/libraries/qt-jdenticon/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1dk2cmz34pdn79k6lq6jlbvy0gfp0w2vv1w4f8c9xmgmf6brcxq1";
> +  };
> +
> +  nativeBuildInputs = [ qmake ];
> +  buildInputs = [ qtbase ];
> +
> +  dontWrapQtApps = true;

I quote a paragraph from `doc/languages-frameworks/qt.section.md` file:
``` html
    <para>
      All Qt packages must include <literal>wrapQtAppsHook</literal> in
      <literal>nativeBuildInputs</literal>, or you must explicitly set
      <literal>dontWrapQtApps</literal>.
    </para>
```
Before I added this option the build of the package was producing an empty directory. If I’m not mistaken just by adding this option it made everything work as expected.
