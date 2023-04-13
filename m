From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-dotnettools.csharp: 1.25.0 -> 1.25.4
Date: Thu, 13 Apr 2023 00:46:24 +0000
Message-ID: <225247.rc1164809717@nixpkgs.nixlore.dev>
In-Reply-To: <225247.rc1164806035@nixpkgs.nixlore.dev>
References: <225247@nixpkgs.nixlore.dev> <225247.rc1164806035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225247#discussion_r1164809717
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csharp/default.nix b/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csharp/default.nix
> @@ -89,6 +89,11 @@ vscode-utils.buildVscodeMarketplaceExtension rec {
>        -E -e 's/(this\._pipePath=[a-zA-Z0-9_]+\.join\()([a-zA-Z0-9_]+\.getExtensionPath\(\)[^,]*,)/\1require("os").tmpdir(), "'"$ext_unique_id"'"\+/g' \
>        "$PWD/dist/extension.js"
>  
> +    # Fix reference to uname
> +    sed -i \
> +      -E -e 's_uname -m_${coreutils}/bin/uname -m_g' \
> +      "$PWD/dist/extension.js"

I'll fix this on the next PR to update the extension (along with replacing `sed` with `substituteInPlace`).

Version 1.25.5 is already out but it seems to be a pre-release one so I've kept it out of the update.
