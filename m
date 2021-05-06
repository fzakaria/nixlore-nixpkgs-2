From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-utilities: version test
Date: Thu, 06 May 2021 09:43:23 +0000
Message-ID: <121896.rc627266822@nixpkgs.nixlore.dev>
In-Reply-To: <121896@nixpkgs.nixlore.dev>
References: <121896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121896#discussion_r627266822
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -75,6 +75,11 @@ let
>        inherit (self) runtimeShell;
>      };
>  
> +  testUtilities = self: super:
> +    import ../build-support/test-utilities.nix {
> +      inherit (self) runCommand;
> +    };

```suggestion
    super.callPackages ../build-support/test-utilities.nix {};
```

Haven't tested this, but should be lower maintenance. See also next comment.
