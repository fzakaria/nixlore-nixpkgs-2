From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lambda-lisp: init at 2022-08-18
Date: Thu, 05 Oct 2023 18:07:49 +0000
Message-ID: <242101.rc1347802957@nixpkgs.nixlore.dev>
In-Reply-To: <242101.patch.52bdc84582b4@nixpkgs.nixlore.dev>
References: <242101@nixpkgs.nixlore.dev> <242101.patch.52bdc84582b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242101#discussion_r1347802957
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lambda-lisp/sources.nix b/pkgs/development/interpreters/lambda-lisp/sources.nix
> @@ -0,0 +1,50 @@
> [...]
> +  };
> +
> +  blcSrc = fetchurl {
> +    url = "${justineLolArchive}Blc.S?v=${blcVersion}";
> +    hash = "sha256-qt7vDtn9WvDoBaLESCyyscA0u74914e8ZKhLiUAN52A=";
> +  };
> +
> +  flatSrc = fetchurl {

Please make a issue upstream asking them to vendor the files from lambda/ or checking for their existence before `wget`, that way the makefile targets(ex: `interpreters`) could be used.

Or email justine to ask for the files to be put in a repo
