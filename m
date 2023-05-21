From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.vadimcn.vscode-lldb: 1.8.1 -> 1.9.1; use `buildNpmPackage`
Date: Sun, 21 May 2023 15:00:07 +0000
Message-ID: <233133.rc1199781879@nixpkgs.nixlore.dev>
In-Reply-To: <233133.patch.cf6ff11e138f@nixpkgs.nixlore.dev>
References: <233133@nixpkgs.nixlore.dev> <233133.patch.cf6ff11e138f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233133#discussion_r1199781879
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix
> @@ -62,8 +79,14 @@ in stdenv.mkDerivation {
>  
>    patches = [ ./cmake-build-extension-only.patch ];
>  
> +  postPatch = ''
> +    # temporary patch for forgotten version updates
> +    substituteInPlace CMakeLists.txt \
> +      --replace "1.9.0" $version

```suggestion
      --replace "1.9.0" ${version}
```
