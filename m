From: "kinnison" <kinnison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update vscode python
Date: Thu, 29 Apr 2021 07:35:57 +0000
Message-ID: <121072.rc622803067@nixpkgs.nixlore.dev>
In-Reply-To: <121072.rc622674483@nixpkgs.nixlore.dev>
References: <121072@nixpkgs.nixlore.dev> <121072.rc622674483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121072#discussion_r622803067
X-GitHub-Login: kinnison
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

I used `buildEnv` because that's what the `with-extensions.nix` approach is to aggregate the extensions together for use.  It would be nicer if there could simply be a declarative dependency in the `ms-python.python` extension, but I couldn't work out how to cause `with-extensions` to then aggregate the extension without changing it to use something other than its direct use of `buildEnv`.
