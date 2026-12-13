From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: 0.5.4 -> 0.5.11
Date: Sun, 13 Dec 2026 10:10:20 +0000
Message-ID: <601763.rc4903486992@nixpkgs.nixlore.dev>
In-Reply-To: <601763.patch.fbb6a63d922e@nixpkgs.nixlore.dev>
References: <601763@nixpkgs.nixlore.dev> <601763.patch.fbb6a63d922e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601763#discussion_r4903486992
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213101020.kxYB699d3RUp6bwMLB4r7iPA9j83BMIYnA3aILqGWRo@z>

> diff --git a/pkgs/by-name/fr/fresh-editor/package.nix b/pkgs/by-name/fr/fresh-editor/package.nix
> @@ -57,14 +59,29 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    # Tests create a local http server to check update functionality
>    __darwinAllowLocalNetworking = true;
>  
> -  # Due to issues with incorrect import paths with the actual app, I have disabled the checks below. Need to report upstream.
> +  preCheck = ''
> +    export HOME=$(mktemp -d)
> +    export TMPDIR=$(mktemp -d)

Replace this with `writableTmpDirAsHomeHook`.
