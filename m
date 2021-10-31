From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcoredbg: init at 1.2.0-825
Date: Sun, 31 Oct 2021 22:42:02 +0000
Message-ID: <103940.rc739886629@nixpkgs.nixlore.dev>
In-Reply-To: <103940.patch.eba0510e180c@nixpkgs.nixlore.dev>
References: <103940@nixpkgs.nixlore.dev> <103940.patch.eba0510e180c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103940#discussion_r739886629
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/netcoredbg/default.nix b/pkgs/development/tools/misc/netcoredbg/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  buildCommand = ''
> +    mkdir -p $out/share/netcoredbg
> +    cp ${unmanaged}/* $out/share/netcoredbg
> +    cp ${managed}/lib/netcoredbg/* $out/share/netcoredbg
> +    makeWrapper $out/share/netcoredbg/netcoredbg $out/bin/netcoredbg

There's no need to use `makeWrapper` here, we can create a symlink instead:
```suggestion
    ln -s $out/share/netcoredbg/netcoredbg $out/bin/netcoredbg
```
