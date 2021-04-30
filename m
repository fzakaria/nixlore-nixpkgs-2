From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Clean up outputs
Date: Fri, 30 Apr 2021 05:33:37 +0000
Message-ID: <111487.rc623622063@nixpkgs.nixlore.dev>
In-Reply-To: <111487.rc622569052@nixpkgs.nixlore.dev>
References: <111487@nixpkgs.nixlore.dev> <111487.rc622569052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111487#discussion_r623622063
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -73,7 +73,7 @@ in rec {
>        mkExtraBuildCommands = cc: ''
>          rsrc="$out/resource-root"
>          mkdir "$rsrc"
> -        ln -s "${cc}/lib/clang/${cc.version}/include" "$rsrc"
> +        ln -s "${cc.lib or cc}/lib/clang/${cc.version}/include" "$rsrc"

See https://github.com/NixOS/nixpkgs/pull/111487#discussion_r623622024
