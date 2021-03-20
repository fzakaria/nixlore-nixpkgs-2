From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_latest: 11 -> 12
Date: Sat, 20 Mar 2021 19:23:30 +0000
Message-ID: <116646.rc598149701@nixpkgs.nixlore.dev>
In-Reply-To: <116646.rc596379566@nixpkgs.nixlore.dev>
References: <116646@nixpkgs.nixlore.dev> <116646.rc596379566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116646#discussion_r598149701
X-GitHub-Login: SuperSandro2000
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

darwin should be part of the inputs. The packages should be inherited one by one. Otherwise it is not that easy to overwrite individual packages.

I think I did not add the inherited part to my suggestions.
