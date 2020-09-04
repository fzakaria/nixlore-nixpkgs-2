From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pdoc3: init at 0.9.1
Date: Fri, 04 Sep 2020 21:05:54 +0000
Message-ID: <97155.rc483843824@nixpkgs.nixlore.dev>
In-Reply-To: <97155.patch.3e28aad1624b@nixpkgs.nixlore.dev>
References: <97155@nixpkgs.nixlore.dev> <97155.patch.3e28aad1624b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97155#discussion_r483843824
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6393,6 +6395,14 @@ in {
> [...]
> +  # Tkinter/tkinter is part of the Python standard library.
> +  # The Python interpreters in Nixpkgs come without tkinter by default.
> +  # To make the module available, we make it available as any other
> +  # Python package.
> +  tkinter = let
> +    py = python.override{x11Support=true;};
> +  in callPackage ../development/python-modules/tkinter { py = py; };
> +

please remove
