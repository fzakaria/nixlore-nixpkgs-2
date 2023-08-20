From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vencord: 1.3.4 -> 1.4.5
Date: Sun, 20 Aug 2023 22:15:11 +0000
Message-ID: <250418.rc1299442954@nixpkgs.nixlore.dev>
In-Reply-To: <250418.patch.cc8283b5c4d5@nixpkgs.nixlore.dev>
References: <250418@nixpkgs.nixlore.dev> <250418.patch.cc8283b5c4d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250418#discussion_r1299442954
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vencord/default.nix b/pkgs/misc/vencord/default.nix
> @@ -50,6 +50,11 @@ buildNpmPackage rec {
>      ./disable-updater-ui.patch
>    ];
>  
> +  postPatch = ''
> +    # Prevent build scripts from including this file in builds
> +    rm src/plugins/_core/settings.tsx.orig

Do you know why it's being created in the first place?
It seems there's also `./scripts/build/common.mjs.orig`
And there are no `./src/utils/updater.ts.orig` and `./src/components/VencordSettings/UpdaterTab.tsx.orig`.
