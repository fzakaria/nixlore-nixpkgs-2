From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix evaluation of i686-linux
Date: Wed, 17 May 2023 11:18:20 +0000
Message-ID: <232259.rc1196335669@nixpkgs.nixlore.dev>
In-Reply-To: <232259.patch.96308a0e065d@nixpkgs.nixlore.dev>
References: <232259@nixpkgs.nixlore.dev> <232259.patch.96308a0e065d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232259#discussion_r1196335669
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -861,7 +861,7 @@ let
>            name = "phptools-vscode";
>            publisher = "devsense";
>            version = "1.33.13032";
> -        } // sources.${stdenv.system};
> +        } // sources.${stdenv.system} or throw "Unsupported system: ${stdenv.system}";

```suggestion
        } // sources.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
```

Everyone will make this mistake given enough exposure to `or`.
 - https://github.com/NixOS/nix/issues/7405
