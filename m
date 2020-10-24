From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-folder2channel: init
Date: Sat, 24 Oct 2020 10:39:14 +0000
Message-ID: <101524.rc511387750@nixpkgs.nixlore.dev>
In-Reply-To: <101524.patch.295828b469cb@nixpkgs.nixlore.dev>
References: <101524@nixpkgs.nixlore.dev> <101524.patch.295828b469cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101524#discussion_r511387750
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-folder2channel/default.nix b/pkgs/tools/package-management/nix-folder2channel/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  nix-folder2channel-script = writeScriptBin "nix-folder2channel" ''
> +    #!${stdenv.shell}
> +    if ! [ -f default.nix ]; then
> +      echo Please run at root of nixpkgs
> +      exit 1
> +    fi
> +
> +    HASH=`nix-build nixos/release.nix -A channel --arg nixpkgs  '{ outPath = ./. ; revCount = "'$(git rev-list HEAD | wc -l)'"; shortRev = "'$(git rev-parse --short HEAD)'"; }' | awk -F'/' '{print $4}'`

```suggestion
    HASH=$(nix-build nixos/release.nix -A channel --arg nixpkgs  '{ outPath = ./. ; revCount = "'$(git rev-list HEAD | wc -l)'"; shortRev = "'$(git rev-parse --short HEAD)'"; }' | awk -F'/' '{print $4}')
```

Or is this not available?
