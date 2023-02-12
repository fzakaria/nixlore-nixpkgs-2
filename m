From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.heystone: fix darwin dylibs
Date: Sun, 12 Feb 2023 01:19:38 +0000
Message-ID: <214680.rc1103718851@nixpkgs.nixlore.dev>
In-Reply-To: <214680.rc1103648964@nixpkgs.nixlore.dev>
References: <214680@nixpkgs.nixlore.dev> <214680.rc1103648964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214680#discussion_r1103718851
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
> @@ -311,6 +311,8 @@ self: super: ({
>    # https://github.com/NixOS/nixpkgs/issues/149692
>    Agda = removeConfigureFlag "-foptimise-heavily" super.Agda;
>  
> +  heystone = addBuildTool super.heystone pkgs.fixDarwinDylibNames;

Well that was silly of me.  I guess it explains why the build succeeded.
