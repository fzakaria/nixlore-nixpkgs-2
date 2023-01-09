From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: fix broken interpreter after recent update
Date: Mon, 09 Jan 2023 13:35:17 +0000
Message-ID: <209844.rc1064646351@nixpkgs.nixlore.dev>
In-Reply-To: <209844.patch.35e24243c386@nixpkgs.nixlore.dev>
References: <209844@nixpkgs.nixlore.dev> <209844.patch.35e24243c386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209844#discussion_r1064646351
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitkraken/default.nix b/pkgs/applications/version-management/gitkraken/default.nix
> @@ -124,6 +124,9 @@ let
>        pushd $out/share/${pname}
>        patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" ${pname}
>  
> +      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" chrome-sandbox
> +      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" chrome_crashpad_handler

```suggestion
      for file in ${pname} chrome-sandbox chrome_crashpad_handler; do
        patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $file
      done
```
