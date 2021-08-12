From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/graphics: replace name with pname&version
Date: Thu, 12 Aug 2021 22:16:58 +0000
Message-ID: <133649.rc688120981@nixpkgs.nixlore.dev>
In-Reply-To: <133649.patch.63c0bce35987@nixpkgs.nixlore.dev>
References: <133649@nixpkgs.nixlore.dev> <133649.patch.63c0bce35987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133649#discussion_r688120981
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/escrotum/default.nix b/pkgs/tools/graphics/escrotum/default.nix
> @@ -2,7 +2,8 @@
>  }:
>  
>  with python2Packages; buildPythonApplication {
> -  name = "escrotum-2019-06-10";
> +  pname = "escrotum";
> +  version = "unstable-2019-06-10";

This changes the package name.

AFAIK, Nix still ignores pname and version fields and parses the version from the name field. For Nix, versions always start with the number, so if you use `version = "unstable-2019-06-10";`, the Nix will show name as `escrotum-unstable` and version as `2019-06-10`.

It’s better to make this explicit:
```suggestion
  pname = "escrotum-unstable";
  version = "2019-06-10";
```

On the other hand, if we want to use pname & version to generate package list for Repology, the pname should stay “escrotum”.
