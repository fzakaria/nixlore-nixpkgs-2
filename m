From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis-desktop-manager: 0.9.1 -> 2022.5, rename to RESP.app
Date: Fri, 11 Nov 2022 11:42:44 +0000
Message-ID: <200557.rc1020144633@nixpkgs.nixlore.dev>
In-Reply-To: <200557.rc1020098532@nixpkgs.nixlore.dev>
References: <200557@nixpkgs.nixlore.dev> <200557.rc1020098532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200557#discussion_r1020144633
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/resp-app/default.nix b/pkgs/applications/misc/resp-app/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +    "src/resp.pro"
> +  ];
> +
> +  dontWrapQtApps = true;
> +
> +  postInstall = ''
> +    buildPythonPath "$out $pythonPath"
> +    wrapProgram $out/bin/resp \

Without this double wrapping, I couldn't get our packaged `pyotherside` into the wrapper and saw this error:
```
"PyOtherSide error: Traceback (most recent call last):\n\n  File \"qrc:/python//formatters/__init__.py\", line 1, in <module>\n    from .binary import BinaryFormatter\n\n  File \"qrc:/python//formatters/binary.py\", line 1, in <module>\n    import bitstring\n\nModuleNotFoundError: No module named 'bitstring'\n"
```
