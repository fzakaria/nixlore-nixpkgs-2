From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_latest: 11 -> 12
Date: Fri, 19 Mar 2021 14:07:07 +0000
Message-ID: <116646.rc597706184@nixpkgs.nixlore.dev>
In-Reply-To: <116646.rc596379566@nixpkgs.nixlore.dev>
References: <116646@nixpkgs.nixlore.dev> <116646.rc596379566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116646#discussion_r597706184
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/12/lldb.nix b/pkgs/development/compilers/llvm/12/lldb.nix
> @@ -0,0 +1,99 @@
> [...]
> +  ++ lib.optionals stdenv.isDarwin [
> +    darwin.libobjc
> +    darwin.apple_sdk.libs.xpc
> +    darwin.apple_sdk.frameworks.Foundation
> +    darwin.bootstrap_cmds
> +    darwin.apple_sdk.frameworks.Carbon
> +    darwin.apple_sdk.frameworks.Cocoa
> +  ];

@SuperSandro2000 what's the reasoning for this btw? IMO this makes it worse as it isn't clear if they are part of `all-packages.nix` or inherited (e.g. form the `darwin` attrset). And this suggested change is incomplete, breaking the evaluation: https://gist.github.com/GrahamcOfBorg/285deb2c69282dad18527d1a851e614f
