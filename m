From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_protontricks:_1.6.1_=E2=86=92_1.6.2?=
Date: Wed, 01 Dec 2021 04:59:46 +0000
Message-ID: <148093.rc759854999@nixpkgs.nixlore.dev>
In-Reply-To: <148093.patch.bc25e8f24f31@nixpkgs.nixlore.dev>
References: <148093@nixpkgs.nixlore.dev> <148093.patch.bc25e8f24f31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148093#discussion_r759854999
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/protontricks/default.nix b/pkgs/tools/package-management/protontricks/default.nix
> @@ -55,6 +56,10 @@ buildPythonApplication rec {
>  
>    pythonImportsCheck = [ "protontricks" ];
>  
> +  passthru.updateScript = nix-update-script {
> +    attrPath = pname;
> +  };
> +

The default updater for `buildPythonApplication` doesn't work because it expects a stable release: https://github.com/NixOS/nixpkgs/blob/bc25e8f24f317daadaa8b19ed3d5c1937ae9cb69/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py#L208-L210

but protontricks is only "released" through tags: 
- https://github.com/Matoking/protontricks/releases
- https://github.com/Matoking/protontricks/tags
