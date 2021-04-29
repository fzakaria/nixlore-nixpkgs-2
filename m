From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update vscode python
Date: Thu, 29 Apr 2021 02:39:37 +0000
Message-ID: <121072.rc622695795@nixpkgs.nixlore.dev>
In-Reply-To: <121072.rc622674483@nixpkgs.nixlore.dev>
References: <121072@nixpkgs.nixlore.dev> <121072.rc622674483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121072#discussion_r622695795
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -702,9 +702,15 @@ let
> [...]
> +        raw-package = callPackage ./python {
> +          extractNuGet = callPackage ./python/extract-nuget.nix { };
> +        };
> +      in
> +        buildEnv {
> +          name = "vscode-extension-ms-python-python-full";
> +          paths = [ raw-package self.ms-toolsai.jupyter ];
> +        };

I would rather avoid bringing in `buildFHSUserEnv` as it's a big hammer.

I think buildEnv is not a bad idea. The more "proper" solution would probably be to have some way to express other extensions as a dependency, then collapse them all when manifesting the final vscode installation.
