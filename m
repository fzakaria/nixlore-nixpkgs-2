From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sphinx-intl: init at 2.0.1
Date: Thu, 08 Oct 2020 17:27:43 +0000
Message-ID: <99544.rc501889873@nixpkgs.nixlore.dev>
In-Reply-To: <99544.patch.20d63ebea91e@nixpkgs.nixlore.dev>
References: <99544@nixpkgs.nixlore.dev> <99544.patch.20d63ebea91e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99544#discussion_r501889873
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-intl/default.nix b/pkgs/development/python-modules/sphinx-intl/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  propagatedBuildInputs = [ Babel click sphinx ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Translation support for Sphinx";
> +    homepage = "https://github.com/sphinx-doc/sphinx-intl";
> +    license = licenses.bsd2;
> +    maintainers = with lib.maintainers; [ euandreh ];

`lib` is not required here, as its already in scope due to the `with stdenv.lib;` above.
```suggestion
    maintainers = with maintainers; [ euandreh ];
```
