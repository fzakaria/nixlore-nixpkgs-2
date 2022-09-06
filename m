From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.telegraph: init at 2.1.0
Date: Tue, 06 Sep 2022 01:08:41 +0000
Message-ID: <189887.rc963174053@nixpkgs.nixlore.dev>
In-Reply-To: <189887.rc963087144@nixpkgs.nixlore.dev>
References: <189887@nixpkgs.nixlore.dev> <189887.rc963087144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189887#discussion_r963174053
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/telegraph/default.nix b/pkgs/development/python-modules/telegraph/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "2.1.0";
> +  disabled = pythonOlder "3.6";
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "fqN7yHCNo/42aCfKv9k77Fi2+ggM1l3sf7X5coUiVpA=";
> +  };
> +
> +  doCheck = false;

Use `disabledTests` to disable theses specific tests. They fail because the sandbox which nix uses to build prevents network access.
