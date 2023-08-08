From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testers.hasPkgConfigModules: allow checking multiple pkg-config mods
Date: Tue, 08 Aug 2023 12:31:39 +0000
Message-ID: <247920.rc1287049512@nixpkgs.nixlore.dev>
In-Reply-To: <247920.patch.feabc3db0fa3@nixpkgs.nixlore.dev>
References: <247920@nixpkgs.nixlore.dev> <247920.patch.feabc3db0fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247920#discussion_r1287049512
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/hasPkgConfigModules/tester.nix b/pkgs/build-support/testers/hasPkgConfigModules/tester.nix
> @@ -30,18 +29,20 @@ runCommand testName {
> [...]
> -      echo "$version" > $out
> -    else
> -      echo "These modules were available in the input propagation closure:"
> -      pkg-config --list-all
> -      echo "❌ pkg-config module $moduleName was not found"
> -      false
> -    fi
> +    for moduleName in ${lib.escapeShellArgs moduleNames}; do

```suggestion
    for moduleName in $moduleNames; do
```

(and define a `moduleNames` variable above)

This way we create less source garbage in the store.
