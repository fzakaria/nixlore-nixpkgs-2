From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/druid: init module and package
Date: Fri, 26 Jul 2024 18:55:20 +0000
Message-ID: <219942.rc1693473639@nixpkgs.nixlore.dev>
In-Reply-To: <219942.rc1535826659@nixpkgs.nixlore.dev>
References: <219942@nixpkgs.nixlore.dev> <219942.rc1535826659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219942#discussion_r1693473639
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/druid/package.nix b/pkgs/by-name/dr/druid/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  loadJars = concatStringsSep "\n" (
> +    forEach libJars
> +      (
> +        jar: "cp ${jar} $out/lib/"
> +      )
> +  );
> +  installPhase = ''
> +    echo $out

I agree with @illustris please remove `echo $out`
