From: "Hal223" <Hal223@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: 0.5.4 -> 0.5.11
Date: Sun, 13 Dec 2026 18:31:41 +0000
Message-ID: <601763.rc4905568838@nixpkgs.nixlore.dev>
In-Reply-To: <601763.rc4905524979@nixpkgs.nixlore.dev>
References: <601763@nixpkgs.nixlore.dev> <601763.rc4905524979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601763#discussion_r4905568838
X-GitHub-Login: Hal223
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/fresh-editor/package.nix b/pkgs/by-name/fr/fresh-editor/package.nix
> @@ -57,14 +61,28 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    # Tests create a local http server to check update functionality
>    __darwinAllowLocalNetworking = true;
>  
> -  # Due to issues with incorrect import paths with the actual app, I have disabled the checks below. Need to report upstream.
> +  preCheck = ''
> +    export TMPDIR=$(mktemp -d)

added comments for clarification,
TMPDIR does exist by default, moved it to a new location so that HOME isn't inside it.
Thought this would be better practice than skipping the `durable_staging_is_not_under_the_temp_directory` test
