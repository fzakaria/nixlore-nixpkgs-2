From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Implement overrideAttrs that composes with buildEnv/withExtensions
Date: Mon, 08 Nov 2021 19:36:13 +0000
Message-ID: <144564.rc745034387@nixpkgs.nixlore.dev>
In-Reply-To: <144564.rc745031171@nixpkgs.nixlore.dev>
References: <144564@nixpkgs.nixlore.dev> <144564.rc745031171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144564#discussion_r745034387
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
> @@ -37,6 +37,8 @@ with pkgs;
>  
>    cross = callPackage ./cross {};
>  
> +  php = recurseIntoAttrs (callPackages ./php {});

Sure, makes sense, also there's no real need to test for different versions here I would think either since this would mostly cover the PHP code itself.
