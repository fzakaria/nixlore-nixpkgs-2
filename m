From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deepl: init at 1.13.0
Date: Thu, 06 Apr 2023 23:59:01 +0000
Message-ID: <216937.rc1160342538@nixpkgs.nixlore.dev>
In-Reply-To: <216937.r1375692413@nixpkgs.nixlore.dev>
References: <216937@nixpkgs.nixlore.dev> <216937.r1375692413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216937#discussion_r1160342538
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6493,6 +6493,8 @@ with pkgs;
>  
>    ddrutility = callPackage ../tools/system/ddrutility { };
>  
> +  deepl = python3Packages.callPackage ../development/python-modules/deepl { };

This should probably be in `pkgs/top-level/python-packages.nix` given it's in the python-modules directory. That way it can be built for whatever Python version the dependent packages need

If you really want `deepl` to be accessible from the top-level (rather than as `python3Packages.deepl`), then do the above but change this to an `inherit (python3Packages) deepl;`
