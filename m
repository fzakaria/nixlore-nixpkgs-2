From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devito: init at unstable-2022-04-22
Date: Mon, 28 Mar 2022 12:14:31 +0000
Message-ID: <165484.rc836361581@nixpkgs.nixlore.dev>
In-Reply-To: <165484.patch.8fe808d10a12@nixpkgs.nixlore.dev>
References: <165484@nixpkgs.nixlore.dev> <165484.patch.8fe808d10a12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165484#discussion_r836361581
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devito/default.nix b/pkgs/development/python-modules/devito/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    rev = "bbad3b17be8c9061ca1967760827b2e4b1f11afe";
> +    sha256 = "1yd89jh897fkc7089smgnxmgkvwkd0bsap1i93ixmh7pwzjsbdm3";
> +  };
> +
> +  # several tests fail but they pass outside the build (I've tested it); they are also very slow.
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [

Please clear out this list! There are duplicates and things like pytest-cov and codecov which are normally would go into checkInputs but we remove them all the time because they slow down testing.

It does not matter if upstream defines the dependencies in their requirements.txt if they are obviously unused or wrong.
