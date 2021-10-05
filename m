From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ms-python.python: fix #139813 and #137314 (lttng-ust and libstdc++ errors)
Date: Tue, 05 Oct 2021 08:47:47 +0000
Message-ID: <140564.rc722024289@nixpkgs.nixlore.dev>
In-Reply-To: <140564.patch.1ed093d9c0cc@nixpkgs.nixlore.dev>
References: <140564@nixpkgs.nixlore.dev> <140564.patch.1ed093d9c0cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140564#discussion_r722024289
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/python/default.nix b/pkgs/misc/vscode-extensions/python/default.nix
> @@ -75,6 +75,21 @@ in vscode-utils.buildVscodeMarketplaceExtension rec {
> [...]
>        --replace "\"default\": \"ctags\"" "\"default\": \"${ctagsDefaultsTo}\""
> +
> +
> +    # Similar cleanup to what's done in the `debugpy` python package.
> +    # This prevent our autopatchelf logic to bark on unsupported binaries (`attach_x86.so`
> +    # was problematic) but also should make our derivation less heavy.
> +    (
> +      set -x

```suggestion
```
