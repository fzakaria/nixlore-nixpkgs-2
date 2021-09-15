From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Wed, 15 Sep 2021 02:28:56 +0000
Message-ID: <128749.rc708789253@nixpkgs.nixlore.dev>
In-Reply-To: <128749.patch.4e0c78ac6623@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev> <128749.patch.4e0c78ac6623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#discussion_r708789253
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchnodemodules/default.nix b/pkgs/build-support/fetchnodemodules/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +            node_modules
> +    else
> +        # Copy all modules into a directory
> +        mkdir -p $out/lib
> +        cp -r node_modules $out/lib
> +
> +        # Expose executables in node_modules/.bin
> +        if [[ -n $exposeBin ]]; then

just wondering here what the use case for this would be.
Would we want to expose binaries from the node_modules of a project ?
Were you thinking of `webpack` and those build executables for example ?
I'm wondering if it's not better to provide the node_modules folder as is and let the consumers of that folder handle the binary paths ?
(this is the approach that node2nix takes if I remember correctly). basically if you want in your consuming derivation use a single binary you can address it by path, if you want to make all of those available, you can do `export PATH=node_modules/.bin`
