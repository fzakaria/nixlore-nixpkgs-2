From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmcbeans: init at 1.4.0
Date: Wed, 31 Aug 2022 18:55:08 +0000
Message-ID: <188890.rc959916575@nixpkgs.nixlore.dev>
In-Reply-To: <188890.patch.3196a6d37e74@nixpkgs.nixlore.dev>
References: <188890@nixpkgs.nixlore.dev> <188890.patch.3196a6d37e74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188890#discussion_r959916575
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/tmcbeans/default.nix b/pkgs/applications/editors/tmcbeans/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    comment = "Integrated Development Environment";
> +    desktopName = "Apache NetBeans IDE with TMC";
> +    genericName = "Integrated Development Environment";
> +    categories = [ "Development" ];
> +    icon = "tmcbeans";
> +  };
> +in
> +stdenv.mkDerivation {

It would be simpler to use `rec` here and move the version in the scope of `mkDerivation`. This is how usually other packages are defined. As for `desktopItem`, you can also move that inside `mkDerivation`.
