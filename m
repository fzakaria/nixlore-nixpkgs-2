From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: build from source
Date: Sun, 26 Mar 2023 17:22:27 +0000
Message-ID: <218923.rc1148599795@nixpkgs.nixlore.dev>
In-Reply-To: <218923@nixpkgs.nixlore.dev>
References: <218923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218923#discussion_r1148599795
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
> @@ -37,10 +39,13 @@ let
>      hash = npmDepsHash;
>    };
>  
> +  npmWorkspaceFlag = lib.optionalString (!isNull npmWorkspace) "--workspace ${npmWorkspace}";
> +  npmWorkspacePrefix = lib.optionalString (!isNull npmWorkspace) "${npmWorkspace}/";

We recently removed all calls of isNull
```suggestion
  npmWorkspaceFlag = lib.optionalString (npmWorkspace != null) "--workspace ${npmWorkspace}";
  npmWorkspacePrefix = lib.optionalString (npmWorkspace != null) "${npmWorkspace}/";
```
