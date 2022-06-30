From: "jfchevrette" <jfchevrette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/85] vscode-extensions.ms-python.python: 2022.0.1814523869 -> 2022.9.11791004
Date: Thu, 30 Jun 2022 21:54:25 +0000
Message-ID: <179530.rc911472380@nixpkgs.nixlore.dev>
In-Reply-To: <179530.patch.091233c1de90@nixpkgs.nixlore.dev>
References: <179530@nixpkgs.nixlore.dev> <179530.patch.091233c1de90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179530#discussion_r911472380
X-GitHub-Login: jfchevrette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/python/default.nix b/pkgs/applications/editors/vscode/extensions/python/default.nix
> @@ -1,134 +1,48 @@
> [...]
>    ];
>  
> -  pythonPath = with python3.pkgs; [
> -    setuptools
> +  propagatedBuildInputs = with python3.pkgs; [
> +    debugpy
> +    isort
> +    jedi-language-server

This makes ms-python not build on aarch64-darwin because jedi-language-server depends on pyopenssl which is marked as broken (#175875)

I'm not sure what the policy in such cases?
