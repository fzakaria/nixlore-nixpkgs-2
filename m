From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add libstdc++.so.6 dep for tree-sitter
Date: Fri, 03 Dec 2021 03:18:30 +0000
Message-ID: <147658.rc761620614@nixpkgs.nixlore.dev>
In-Reply-To: <147658.patch.e326a9bd9e06@nixpkgs.nixlore.dev>
References: <147658@nixpkgs.nixlore.dev> <147658.patch.e326a9bd9e06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147658#discussion_r761620614
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
> @@ -113,6 +113,11 @@ in
>        substituteInPlace src/nvim/CMakeLists.txt --replace "    util" ""
>      '';
>  
> +    postFixup = ''
> +      patchelf --add-needed ${gcc.cc.lib}/lib/libstdc++.so.6 $out/bin/nvim

```suggestion
      patchelf --add-needed ${stdenv.cc.cc.lib}/lib/libstdc++.so.6 $out/bin/nvim
```

might work for mac?

could also mark it as `lib.optionalString stdenv.isLinux ''` for now as well
