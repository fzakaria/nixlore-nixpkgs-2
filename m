From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python-keystoneclient: Init at 4.1.0 (+ all openstack dependencies)
Date: Thu, 03 Sep 2020 19:38:52 +0000
Message-ID: <96624.rc483211359@nixpkgs.nixlore.dev>
In-Reply-To: <96624.patch.1bb591c445f3@nixpkgs.nixlore.dev>
References: <96624@nixpkgs.nixlore.dev> <96624.patch.1bb591c445f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96624#discussion_r483211359
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oslo-config/default.nix b/pkgs/development/python-modules/oslo-config/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    sha256 = "1z47kszi1m9gvw4m7xnfy9knln0p5wjnffbgp7wdv1jcbgf87fyz";
> +  };
> +
> +  patches = [ ./tox-pass-system-pythonpath.patch ];
> +
> +  propagatedBuildInputs = [
> +    debtcollector
> +    importlib-metadata

`importlib-metadata` should only be imported on interpreters before 3.8
