From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.chenglou92.rescript-vscode: 1.3.0 -> 1.6.0
Date: Mon, 18 Jul 2022 21:44:10 +0000
Message-ID: <181996.rc923887153@nixpkgs.nixlore.dev>
In-Reply-To: <181996.patch.cc5159e589d1@nixpkgs.nixlore.dev>
References: <181996@nixpkgs.nixlore.dev> <181996.patch.cc5159e589d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181996#discussion_r923887153
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/rescript/rescript-editor-analysis.nix b/pkgs/applications/editors/vscode/extensions/rescript/rescript-editor-analysis.nix
> @@ -1,21 +1,31 @@
> [...]
> +    #    The alternatives are either are not compatible with npm's v2 of package-lock.json
> +    #    (node2nix, npmlock2nix, https://github.com/nix-community/npmlock2nix/issues/153),
> +    #    which is what the upstream uses,
> +    #    or they (nix-npm-buildpackage) fail with some other semi-related errors (https://github.com/nix-community/npmlock2nix/issues/45)
>      cd analysis
> -    substituteInPlace Makefile --replace "/bin/bash" "${bash}/bin/bash"
> +    substituteInPlace Makefile --replace "build: build-analysis-binary build-reanalyze build-tests" "build: build-analysis-binary"
> +    substituteInPlace Makefile --replace "test: test-analysis-binary test-reanalyze" "test: test-analysis-binary"

```suggestion
    substituteInPlace Makefile \
      --replace "build: build-analysis-binary build-reanalyze build-tests" "build: build-analysis-binary" \
      --replace "test: test-analysis-binary test-reanalyze" "test: test-analysis-binary"
```
