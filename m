From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mkdocs-redirects: 1.0.4 -> 1.1.0
Date: Sat, 20 Aug 2022 08:43:57 +0000
Message-ID: <187514.rc950669773@nixpkgs.nixlore.dev>
In-Reply-To: <187514.patch.0e0a74465bb3@nixpkgs.nixlore.dev>
References: <187514@nixpkgs.nixlore.dev> <187514.patch.0e0a74465bb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187514#discussion_r950669773
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-redirects/default.nix b/pkgs/development/python-modules/mkdocs-redirects/default.nix
> @@ -1,29 +1,39 @@
> [...]
>  
> -  pythonImportsCheck = [ "mkdocs" ];
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [
> +    "mkdocs"

it feels like this should be `"mkdocs_redirects`" because that's what this module exports.
