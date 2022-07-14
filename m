From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyqt6: init at 6.3.1
Date: Thu, 14 Jul 2022 15:22:27 +0000
Message-ID: <177530.rc921281774@nixpkgs.nixlore.dev>
In-Reply-To: <177530.rc913686880@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev> <177530.rc913686880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530#discussion_r921281774
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqtwebengine/6.x.nix b/pkgs/development/python-modules/pyqtwebengine/6.x.nix
> @@ -0,0 +1,86 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +    --replace \
> +    '[tool.sip.project]' \
> +    '[tool.sip.project]
> +    sip-include-dirs = ["${pyqt6}/${python.sitePackages}/PyQt6/bindings"]'

this throws

> ```pip._vendor.tomli.TOMLDecodeError: Expected newline or end of document after a statement (at line 23, column 19)```

line 23 is

> ```[tool.sip.project]```

fix:

```diff
-  '...\n...'
+  $'...\n...'
```
