From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.hydrus: init at 413
Date: Sun, 18 Oct 2020 22:09:52 +0000
Message-ID: <101034.rc507221638@nixpkgs.nixlore.dev>
In-Reply-To: <101034.r511263032@nixpkgs.nixlore.dev>
References: <101034@nixpkgs.nixlore.dev> <101034.r511263032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101034#discussion_r507221638
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hydrus/default.nix b/pkgs/development/python-modules/hydrus/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    # Move the hydrus module and related directories
> +    mkdir -p $out/${python.sitePackages}
> +    mv {hydrus,static} $out/${python.sitePackages}
> +    mkdir $out/doc/
> +    mv help $out/doc/

Minor nit: Maybe you should `mv help $out/doc/`, i.e. don't have the extra layer $out/doc/help?
