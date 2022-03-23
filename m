From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn2nix: preserve top-level package.json resolutions field in workspace
Date: Wed, 23 Mar 2022 00:51:54 +0000
Message-ID: <128119.rc832745486@nixpkgs.nixlore.dev>
In-Reply-To: <128119.rc832725973@nixpkgs.nixlore.dev>
References: <128119@nixpkgs.nixlore.dev> <128119.rc832725973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128119#discussion_r832745486
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
> @@ -170,6 +171,8 @@ in rec {
>  
>      packageGlobs = package.workspaces;
>  
> +    packageResolutions = package.resolutions;

Not sure how serialization matters here, what gets serialized to `null`? If the attribute doesn't exist, Nix would've thrown an error.
