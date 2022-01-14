From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add libstdc++.so.6 dep for tree-sitter
Date: Fri, 14 Jan 2022 00:41:50 +0000
Message-ID: <147658.rc784428874@nixpkgs.nixlore.dev>
In-Reply-To: <147658.patch.e326a9bd9e06@nixpkgs.nixlore.dev>
References: <147658@nixpkgs.nixlore.dev> <147658.patch.e326a9bd9e06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147658#discussion_r784428874
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
> @@ -113,6 +113,8 @@ in
>        substituteInPlace src/nvim/CMakeLists.txt --replace "    util" ""
>      '';
>  
> +    NIX_LDFLAGS = optional link-lstdcpp [ "-lstdc++"];

Let's just add a comment, as to why this is necessary
```suggestion
    # For treesitter plugins, libstdc++.so.6 will be needed
    NIX_LDFLAGS = [ "-lstdc++"];
```
