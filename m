From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust-analyzer: 2021-08-02 -> 2021-08-09 and some fixes for the extension
Date: Tue, 10 Aug 2021 06:01:28 +0000
Message-ID: <133290.rc685713939@nixpkgs.nixlore.dev>
In-Reply-To: <133290.rc685678412@nixpkgs.nixlore.dev>
References: <133290@nixpkgs.nixlore.dev> <133290.rc685678412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133290#discussion_r685713939
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/rust-analyzer/default.nix b/pkgs/misc/vscode-extensions/rust-analyzer/default.nix
> @@ -12,23 +12,34 @@ let
> [...]
> -      npm run package
> -      mkdir $vsix
> -      cp ${pname}.vsix $vsix/${pname}.zip
> +      jq '
> +        .releaseTag = $ENV.releaseTag |
> +        .enableProposedApi = false |
> +        walk(del(.["$generated-start"]?) | del(.["$generated-end"]?))
> +      ' package.json >package.json.new

FIxed.
