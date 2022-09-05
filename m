From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gourmand: init at 1.0.0, +dependency
Date: Mon, 05 Sep 2022 14:30:19 +0000
Message-ID: <151923.rc962964268@nixpkgs.nixlore.dev>
In-Reply-To: <151923.patch.14bb3529bb5b@nixpkgs.nixlore.dev>
References: <151923@nixpkgs.nixlore.dev> <151923.patch.14bb3529bb5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151923#discussion_r962964268
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ebooklib/default.nix b/pkgs/development/python-modules/ebooklib/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "EbookLib";
> +    sha256 = "sha256-/iPiLCgFAZbGjbPnsTsle/OUJtknyzlcbyzBOsETJ/E=";
> +  };
> +
> +  propagatedBuildInputs = [ lxml six ];
> +

Maybe you could explicitly enforce tests by using `checkInputs = [ pytestCheckHook ];` and also use `pythonImportsCheck = [ "ebooklib"];`
