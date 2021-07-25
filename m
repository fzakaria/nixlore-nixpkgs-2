From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Pslab python lib
Date: Sun, 25 Jul 2021 13:48:52 +0000
Message-ID: <129578.rc676149454@nixpkgs.nixlore.dev>
In-Reply-To: <129578.rc674794233@nixpkgs.nixlore.dev>
References: <129578@nixpkgs.nixlore.dev> <129578.rc674794233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129578#discussion_r676149454
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pslab/default.nix b/pkgs/development/python-modules/pslab/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "2.4.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0iifjz7j6g982sc1id91d2krrv6zr42v2fzln9kw7nwjzg1j2j3a";
> +  };
> +
> +  # Tests not included in the pypi archive

I don't know how to blacklists the python files that fail to load on "setup.py test". I asked upstream how they run the tests. They have in some files even old names for their own libs (PSL instead of pslab...).

I can download from github but I'll have to write "Upstream seems not to maintain the tests" and set doCheck = false. I don't want to fix their tests to get this merged, if possible.
