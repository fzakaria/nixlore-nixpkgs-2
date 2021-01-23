From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Sat, 23 Jan 2021 14:45:10 +0000
Message-ID: <109393.rc563160677@nixpkgs.nixlore.dev>
In-Reply-To: <109393.rc563158448@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.rc563158448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r563160677
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/bee/bee-clef.nix b/pkgs/applications/networking/bee/bee-clef.nix
> @@ -0,0 +1,71 @@
> [...]
> +  buildPhase = " "; # we don't want the Makefile to be run
> +
> +  # this intentionally reproduces the same directory structure as it
> +  # is in the upstream repo, but only copies the files that are
> +  # needed.
> +  installPhase = ''
> +    mkdir -p $out/lib/systemd/system
> +    cp packaging/clef-service $out

or even into `$out/share/bee-clef/`? reasoning: i don't think we want this helper script in the path of the users who installed the package.

hrm, or maybe into `bin/` indeed, but then with a proper name: `bee-clef-service`. it might make sense to be able to start the service by hand in the foreground.
