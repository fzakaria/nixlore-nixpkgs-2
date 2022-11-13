From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marksman: init at 2022-12-28
Date: Sun, 13 Nov 2022 22:31:52 +0000
Message-ID: <193682.rc1020975073@nixpkgs.nixlore.dev>
In-Reply-To: <193682.rc1018275932@nixpkgs.nixlore.dev>
References: <193682@nixpkgs.nixlore.dev> <193682.rc1018275932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193682#discussion_r1020975073
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/marksman/default.nix b/pkgs/development/tools/marksman/default.nix
> @@ -0,0 +1,50 @@
> +{ lib
> +, fetchFromGitHub
> +, buildDotnetModule
> +, dotnetCorePackages
> +}:
> +
> +buildDotnetModule rec {

Why would we want to use that here? Just to substitute version in the fetcher? The fetcher is FOD anyway, so it would only work when taking extra care to overwrite the fetcher which is not documented anywhere. More the opposite is that src is always overwritten in all examples. Also people tend to use e.g. pname all over the place which would catastrophically fail with finalAttrs.
