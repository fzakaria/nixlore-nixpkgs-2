From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update vscode python
Date: Thu, 29 Apr 2021 01:25:01 +0000
Message-ID: <121072.rc622674483@nixpkgs.nixlore.dev>
In-Reply-To: <121072.patch.b71773ee0762@nixpkgs.nixlore.dev>
References: <121072@nixpkgs.nixlore.dev> <121072.patch.b71773ee0762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121072#discussion_r622674483
X-GitHub-Login: SuperSandro2000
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

I am not sure about this change and I couldn't find a similar example in the current code. @jonringer does this work? Does this work with buildFHSUserEnv?
