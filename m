From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emote: init at 2.0.0
Date: Sun, 15 Aug 2021 02:42:08 +0000
Message-ID: <134096.rc689019268@nixpkgs.nixlore.dev>
In-Reply-To: <134096.patch.20f1be7ab7b3@nixpkgs.nixlore.dev>
References: <134096@nixpkgs.nixlore.dev> <134096.patch.20f1be7ab7b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134096#discussion_r689019268
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4443,6 +4443,8 @@ with pkgs;
>      autoreconfHook = buildPackages.autoreconfHook269;
>    };
>  
> +  emote = callPackage ../tools/inputmethods/emote { };

```suggestion
  emote = with python3Packages; toPythonApplication emote;
```

and add `emote = callPackage ../tools/inputmethods/emote { };` to pkgs/top-level/python-packages.nix
