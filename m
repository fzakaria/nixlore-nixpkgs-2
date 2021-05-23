From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Sun, 23 May 2021 15:49:53 +0000
Message-ID: <121583.rc637565645@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#discussion_r637565645
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/nix-prefetch-vscode-mktplc/default.nix b/pkgs/misc/vscode-extensions/nix-prefetch-vscode-mktplc/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    chmod +x $out/bin/${pname}
> +  '';
> +
> +  postFixup = let
> +    runtimePath = lib.makeBinPath buildInputs;
> +  in ''
> +    sed -i "2 i export PATH=${runtimePath}" "$out/bin/${pname}"
> +  '';

```suggestion
  postFixup = ''
    sed -i "2 i export PATH=${lib.makeBinPath buildInputs}" "$out/bin/${pname}"
  '';
```
