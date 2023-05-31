From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tests: Add test for VS Code - Remote SSH
Date: Wed, 31 May 2023 14:17:25 +0000
Message-ID: <207646.rc1211795523@nixpkgs.nixlore.dev>
In-Reply-To: <207646.patch.8bf8b8fd68b6@nixpkgs.nixlore.dev>
References: <207646@nixpkgs.nixlore.dev> <207646.patch.8bf8b8fd68b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207646#discussion_r1211795523
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/update-vscode.sh b/pkgs/applications/editors/vscode/update-vscode.sh
> @@ -14,15 +14,37 @@ if [ ! -f "$ROOT/vscode.nix" ]; then
> [...]
> +# Split output by newlines into Bash array
> +readarray -t VSCODE_X64_LINUX <<< $(nix-prefetch-url --print-path ${VSCODE_X64_LINUX_URL})
> +
> +VSCODE_X64_LINUX_SHA256=${VSCODE_X64_LINUX[0]}
> +VSCODE_X64_LINUX_PATH=${VSCODE_X64_LINUX[1]}
>  sed -i "s/x86_64-linux = \".\{52\}\"/x86_64-linux = \"${VSCODE_X64_LINUX_SHA256}\"/" "$ROOT/vscode.nix"
> 
> +tar xf $VSCODE_X64_LINUX_PATH -C $TEMP_FOLDER

```suggestion
sed -i "s/x86_64-linux = \".\{52\}\"/x86_64-linux = \"${VSCODE_X64_LINUX[0]}\"/" "$ROOT/vscode.nix"

tar xf ${VSCODE_X64_LINUX[1]} -C $TEMP_FOLDER
```
less code probably helps readability more here
