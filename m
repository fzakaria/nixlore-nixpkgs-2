From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcoredbg: init at 1.2.0-825
Date: Tue, 26 Oct 2021 03:59:51 +0000
Message-ID: <103940.rc736124438@nixpkgs.nixlore.dev>
In-Reply-To: <103940.patch.eba0510e180c@nixpkgs.nixlore.dev>
References: <103940@nixpkgs.nixlore.dev> <103940.patch.eba0510e180c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103940#discussion_r736124438
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/netcoredbg/default.nix b/pkgs/development/tools/misc/netcoredbg/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  inherit pname version;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  buildCommand = ''
> +    mkdir -p $out
> +    cp ${unmanaged}/* $out
> +    cp ${managed}/lib/netcoredbg/* $out

Doesn't `{managed}/lib/netcorebdg` contain a ton of DLLs? If that's the case, we don't want to pollute `$out`.
```suggestion
    cp -r ${managed}/lib/netcoredbg $out/lib
```
