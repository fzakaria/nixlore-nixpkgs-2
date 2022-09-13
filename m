From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.consul2: init at 0.1.5
Date: Tue, 13 Sep 2022 22:31:49 +0000
Message-ID: <191068.rc970133394@nixpkgs.nixlore.dev>
In-Reply-To: <191068.patch.96480216ec4c@nixpkgs.nixlore.dev>
References: <191068@nixpkgs.nixlore.dev> <191068.patch.96480216ec4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191068#discussion_r970133394
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/consul2/default.nix b/pkgs/development/python-modules/consul2/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "0.1.5";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-KchZ3nPhfzarmb6DH9wdkk8W6HciMyd6KO+St7mZlc0=";
> +  };
> +
> +  buildInputs = [ requests six pytest ];

These need to be `propagatedBuildInputs` for python packages, else they will not be included as runtime dependencies.

Also, I doubt `pytest` is a dependency for anything other than the `checkPhase`, which we're you're not currently running.
