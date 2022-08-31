From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmcbeans: init at 1.4.0
Date: Wed, 31 Aug 2022 19:06:41 +0000
Message-ID: <188890.rc959934133@nixpkgs.nixlore.dev>
In-Reply-To: <188890.patch.3196a6d37e74@nixpkgs.nixlore.dev>
References: <188890@nixpkgs.nixlore.dev> <188890.patch.3196a6d37e74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188890#discussion_r959934133
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/tmcbeans/default.nix b/pkgs/applications/editors/tmcbeans/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    hash = "sha512-kugZ7DAarbKK8RvOx7VYIpCwNhm3QVBlvqy+R7oeDDTT0LeDtHsWNIpIQSgT7t9MExfG1X9bqCqspJwYQxUG5g==";
> +  };
> +
> +  patchPhase = ''
> +    # Perform some path patching.
> +    patchShebangs .
> +
> +    find -name \*.exe -exec rm -f {} \;

I think it would be better to have this in `installPhase`. `patchPhase` is used for stuff like, well, patching things before running scripts/build systems, or deleting things that break these scripts/builds systems.
