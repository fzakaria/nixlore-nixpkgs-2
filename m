From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.consul2: init at 0.1.5
Date: Wed, 14 Sep 2022 20:56:18 +0000
Message-ID: <191068.rc971288571@nixpkgs.nixlore.dev>
In-Reply-To: <191068.rc970132298@nixpkgs.nixlore.dev>
References: <191068@nixpkgs.nixlore.dev> <191068.rc970132298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191068#discussion_r971288571
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/consul2/default.nix b/pkgs/development/python-modules/consul2/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-KchZ3nPhfzarmb6DH9wdkk8W6HciMyd6KO+St7mZlc0=";
> +  };
> +
> +  buildInputs = [ requests six pytest ];
> +
> +  # No tests distributed. https://github.com/cablehead/python-consul/issues/133

It's looking for the package `pytest-twisted` rather than `twisted` itself, and you could always substitute the included binaries for symlinks to our `consul` package in the `preCheck`.

I'm keen on tests because without them this package is liable to get silently broken by auto-updates.
