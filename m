From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: don't hardcode /nix/store (no rebuilds changes)
Date: Thu, 23 Mar 2023 18:38:20 +0000
Message-ID: <222766.rc1146663127@nixpkgs.nixlore.dev>
In-Reply-To: <222766.rc1146652458@nixpkgs.nixlore.dev>
References: <222766@nixpkgs.nixlore.dev> <222766.rc1146652458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222766#discussion_r1146663127
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -304,8 +304,8 @@ stdenv.mkDerivation (finalAttrs: {
>          if dl.pkg == null then ''
>            # remove the dependency on the library by replacing it with an invalid path
>            for file in $(grep -lr '"${dl.name}"' src); do
> -            echo "patching dlopen(\"${dl.name}\", …) in $file to an invalid store path ("/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-not-implemented/${dl.name}")…"
> -            substituteInPlace "$file" --replace '"${dl.name}"' '"/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-not-implemented/${dl.name}"'
> +            echo "patching dlopen(\"${dl.name}\", …) in $file to an invalid store path ("${builtins.storeDir}/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-not-implemented/${dl.name}")…"

> Making a comment storeDir-dependent in `systemd` doesn't feel right: this mainly means that the user has to rebuild everything...

the cache already depends on storeDir so everything has to be rebuilt anyways
