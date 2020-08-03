From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] inkcut: init at 2.1.1
Date: Mon, 03 Aug 2020 17:11:24 +0000
Message-ID: <92990.rc464546756@nixpkgs.nixlore.dev>
In-Reply-To: <92990.patch.fd50bea0d2ac@nixpkgs.nixlore.dev>
References: <92990@nixpkgs.nixlore.dev> <92990.patch.fd50bea0d2ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92990#discussion_r464546756
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/enaml/default.nix b/pkgs/development/python-modules/enaml/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    owner = "nucleic";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1in5qa5j96qs3gsv8yaxs1l6dbm69xhzvc0pbzg0dd9kpqxfdy1j";
> +  };
> +
> +  # qt bindings cannot be found during tests
> +  doCheck = false;

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors.
