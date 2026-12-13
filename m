From: "Hal223" <Hal223@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: 0.5.4 -> 0.5.11
Date: Sun, 13 Dec 2026 18:09:37 +0000
Message-ID: <601763.rc4905467731@nixpkgs.nixlore.dev>
In-Reply-To: <601763.rc4903486992@nixpkgs.nixlore.dev>
References: <601763@nixpkgs.nixlore.dev> <601763.rc4903486992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601763#discussion_r4905467731
X-GitHub-Login: Hal223
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213180937.P5TkZ-RicJQ1iB9faneX7X3X8SJ2ihar2zCg5CgdC4k@z>

> diff --git a/pkgs/by-name/fr/fresh-editor/package.nix b/pkgs/by-name/fr/fresh-editor/package.nix
> @@ -57,14 +59,29 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    # Tests create a local http server to check update functionality
>    __darwinAllowLocalNetworking = true;
>  
> -  # Due to issues with incorrect import paths with the actual app, I have disabled the checks below. Need to report upstream.
> +  preCheck = ''
> +    export HOME=$(mktemp -d)
> +    export TMPDIR=$(mktemp -d)

switched to use the hook. The `writableTmpDirAsHomeHook` alone is not enough, puts HOME in /build; kept the TMPDIR precheck so HOME is not inside it, that way `durable_staging_is_not_under_the_temp_directory` passes
