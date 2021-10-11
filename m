From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.chenglou92.rescript-vscode: init at 1.1.3
Date: Mon, 11 Oct 2021 12:49:57 +0000
Message-ID: <140433.rc726088120@nixpkgs.nixlore.dev>
In-Reply-To: <140433.patch.dae098f47299@nixpkgs.nixlore.dev>
References: <140433@nixpkgs.nixlore.dev> <140433.patch.dae098f47299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140433#discussion_r726088120
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/rescript/rescript-editor-analysis.nix b/pkgs/misc/vscode-extensions/rescript/rescript-editor-analysis.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rev = "8d0412a72307b220b7f5774e2612760a2d429059";
> +    sha256 = "rHQtfuIiEWlSPuZvNpEafsvlXCj2Uv1YRR1IfvKfC2s=";
> +  }) + "/analysis";
> +
> +  nativeBuildInputs = [ ocaml ];
> +
> +  preBuildPhase = ''
> +    sed -i 's|/bin/bash|${bash}/bin/bash|g' Makefile

```suggestion
  postPatch = ''
    sed -i 's|/bin/bash|${bash}/bin/bash|g' Makefile
```
also this should use substituteInPlace.
