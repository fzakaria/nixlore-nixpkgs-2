From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vadimcn.vscode-lldb: fix on Darwin
Date: Sun, 16 Apr 2023 12:27:19 +0000
Message-ID: <211321.rc1167894080@nixpkgs.nixlore.dev>
In-Reply-To: <211321.patch.d0415e5734f5@nixpkgs.nixlore.dev>
References: <211321@nixpkgs.nixlore.dev> <211321.patch.d0415e5734f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211321#discussion_r1167894080
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix
> @@ -64,6 +72,9 @@ in stdenv.mkDerivation {
>  
>    postConfigure = ''
>      cp -r ${nodeDeps}/lib/{node_modules,package-lock.json} .
> +  '' + lib.optionalString stdenv.isDarwin ''
> +    mkdir -p "$(pwd)/home"
> +    export HOME="$(pwd)/home"

```suggestion
    export HOME="$TMPDIR/home"
    mkdir $HOME
```
we shouldn't just put home into $PWD because it could easily influence the files copied to $out
