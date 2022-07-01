From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/85] vscode-extensions.ms-python.python: 2022.0.1814523869 -> 2022.9.11791004
Date: Fri, 01 Jul 2022 13:58:55 +0000
Message-ID: <179530.rc911989432@nixpkgs.nixlore.dev>
In-Reply-To: <179530.patch.091233c1de90@nixpkgs.nixlore.dev>
References: <179530@nixpkgs.nixlore.dev> <179530.patch.091233c1de90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179530#discussion_r911989432
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/python/default.nix b/pkgs/applications/editors/vscode/extensions/python/default.nix
> @@ -1,134 +1,46 @@
> [...]
> -
> -  postInstall = ''
> -    mkdir -p "$out/$installPrefix/languageServer.${languageServer.version}"
> -    cp -R --no-preserve=ownership ${languageServer}/* "$out/$installPrefix/languageServer.${languageServer.version}"
> -    chmod -R +wx "$out/$installPrefix/languageServer.${languageServer.version}"
> -
> -    patchPythonScript "$out/$installPrefix/pythonFiles/lib/python/isort/main.py"
> +      --replace "\"default\": \"python\"" "\"default\": \"${python3}/bin/python\""

```suggestion
      --replace "\"default\": \"python\"" "\"default\": \"${python3.interpreter}\""
```
