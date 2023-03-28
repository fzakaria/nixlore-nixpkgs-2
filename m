From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: build from source
Date: Tue, 28 Mar 2023 17:56:33 +0000
Message-ID: <218923.rc1150977638@nixpkgs.nixlore.dev>
In-Reply-To: <218923.r1361642203@nixpkgs.nixlore.dev>
References: <218923@nixpkgs.nixlore.dev> <218923.r1361642203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218923#discussion_r1150977638
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
> @@ -37,10 +39,13 @@ let
>      hash = npmDepsHash;
>    };
>  
> +  npmWorkspaceFlag = lib.optionalString (!isNull npmWorkspace) "--workspace ${npmWorkspace}";

Do you think we should just add the flag to `npmFlags` instead of creating another custom variable that doesn't have proper quoting?

(something like `npmFlags = args.npmFlags ++ lib.optionals (npmWorkspace != null) [ "--workspace" npmWorkspace ];` in the below `mkDerivation`?)
