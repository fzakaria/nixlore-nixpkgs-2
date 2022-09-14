From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.consul2: init at 0.1.5
Date: Wed, 14 Sep 2022 11:51:31 +0000
Message-ID: <191068.rc970704702@nixpkgs.nixlore.dev>
In-Reply-To: <191068.rc970132298@nixpkgs.nixlore.dev>
References: <191068@nixpkgs.nixlore.dev> <191068.rc970132298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191068#discussion_r970704702
X-GitHub-Login: jakubgs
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

Well, I copied how `python-consul` is done, and that package uses `fetchPypi`:
https://github.com/NixOS/nixpkgs/blob/8d85443a6577d9c33e66d28f3121341612a405cb/pkgs/development/python-modules/consul/default.nix#L8-L11
If it's preferable to use `fetchFromGitHub` I can certainly do that.
