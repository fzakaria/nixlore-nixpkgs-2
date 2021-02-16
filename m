From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-sha: init at 1.13
Date: Tue, 16 Feb 2021 13:36:58 +0000
Message-ID: <113221.rc576827380@nixpkgs.nixlore.dev>
In-Reply-To: <113221.patch.ab441379e173@nixpkgs.nixlore.dev>
References: <113221@nixpkgs.nixlore.dev> <113221.patch.ab441379e173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113221#discussion_r576827380
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/sha/default.nix b/pkgs/development/ocaml-modules/sha/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  useDune2 = true;
> +
> +  src = fetchgit {
> +    url = "https://github.com/arthurteisseire/ocaml-${pname}.git";
> +    sha256 = "1nfirappw3kspf45vp6f78lg36ksk30d7b2c7ymzqw71hybazs26";
> +    rev = "355de5cba805b2d79e51a2636c2056e72f3f1136";
> +  };
> +

Please enable tests like so:
```suggestion

  doCheck = true;
  checkInputs = [ ounit ];
```

`ounit` needs to be added to inputs as well of course!
