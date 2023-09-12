From: "dmadisetti" <dmadisetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ratarmount: init at 0.14.0
Date: Tue, 12 Sep 2023 18:22:55 +0000
Message-ID: <253711.rc1323408064@nixpkgs.nixlore.dev>
In-Reply-To: <253711.patch.7e7f626d2823@nixpkgs.nixlore.dev>
References: <253711@nixpkgs.nixlore.dev> <253711.patch.7e7f626d2823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253711#discussion_r1323408064
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ratarmountcore/default.nix b/pkgs/development/python-modules/ratarmountcore/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    sha256 = "564393eae729a6fba0ed6964dc5a47d1a4aeabedd3b486a6453bb859a4f9c499";
> +  };
> +
> +  propagatedBuildInputs = [ indexed_gzip indexed_bzip2 indexed_zstd fusepy lzmaffi python-xz rapidgzip rarfile ];
> +
> +  pythonImportsCheck = [ "ratarmountcore" ];
> +
> +  doCheck = false; # unclear cause of errors

I looked into this a bit. Using the [pytestCheckHook](pytestCheckHook) gets the tests running.

However, most of the tests require test articles using a script bundled with ratarmount.
ratarmount calls these tests and does some of its own from what I understand?
So I would just update this comment to `# tests covered by ratarmount` or something

Since you are the author, you might want to think about changing this upstream at some point if you want to decouple them, but I don't think it's that much of a problem.
