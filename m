From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] go,goBuildModules: bump default go version to 1.18
Date: Thu, 30 Jun 2022 06:01:38 +0000
Message-ID: <179622.rc910637540@nixpkgs.nixlore.dev>
In-Reply-To: <179622.patch.bd2d654f81f2@nixpkgs.nixlore.dev>
References: <179622@nixpkgs.nixlore.dev> <179622.patch.bd2d654f81f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179622#discussion_r910637540
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23838,7 +23838,9 @@ with pkgs;
>  
>    gomodifytags = callPackage ../development/tools/gomodifytags { };
>  
> -  go-langserver = callPackage ../development/tools/go-langserver { };
> +  go-langserver = callPackage ../development/tools/go-langserver {



go-langserver is "deprioritised" in favour of gopls. Given that it will likely never work with go1.18 and generics, maybe it should just be removed in nixpkgs, see https://github.com/sourcegraph/go-langserver
