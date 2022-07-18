From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.chenglou92.rescript-vscode: 1.3.0 -> 1.6.0
Date: Mon, 18 Jul 2022 21:43:49 +0000
Message-ID: <181996.rc923886706@nixpkgs.nixlore.dev>
In-Reply-To: <181996.patch.cc5159e589d1@nixpkgs.nixlore.dev>
References: <181996@nixpkgs.nixlore.dev> <181996.patch.cc5159e589d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181996#discussion_r923886706
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/rescript/rescript-editor-analysis.nix b/pkgs/applications/editors/vscode/extensions/rescript/rescript-editor-analysis.nix
> @@ -1,21 +1,31 @@
> [...]
> +    # 1. None of these steps are critical to building the binary output of this derivation. These steps build examples as test cases.
> +    # 2. These steps have failed to build in every which way:
> +    #    These steps involve `npm install` which needs internet connection, which is not allowed in nix-build.
> +    #    None of the usual alternatives succeeded with the offline approach of using package-lock.json.
> +    #    The alternatives are either are not compatible with npm's v2 of package-lock.json
> +    #    (node2nix, npmlock2nix, https://github.com/nix-community/npmlock2nix/issues/153),
> +    #    which is what the upstream uses,
> +    #    or they (nix-npm-buildpackage) fail with some other semi-related errors (https://github.com/nix-community/npmlock2nix/issues/45)

I would recommend to move this out of the string to easily change it in the future without triggering a rebuild
