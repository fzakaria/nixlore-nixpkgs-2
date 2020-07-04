From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kaggle: init at 1.5.6
Date: Sat, 04 Jul 2020 18:16:01 +0000
Message-ID: <92147.rc449794093@nixpkgs.nixlore.dev>
In-Reply-To: <92147.patch.e97b8b629c20@nixpkgs.nixlore.dev>
References: <92147@nixpkgs.nixlore.dev> <92147.patch.e97b8b629c20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92147#discussion_r449794093
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kaggle/default.nix b/pkgs/development/python-modules/kaggle/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  # Tests try to access the network.
> +  checkPhase = ''
> +    export HOME="$TMP"
> +    mkdir -p "$HOME/.kaggle/"
> +    echo '{"username":"foobar","key":"00000000000000000000000000000000"}' > "$HOME/.kaggle/kaggle.json"
> +    $out/bin/kaggle --help > /dev/null
> +  '';
> +  pythonImportsCheck = [ "kaggle" ];

@jonringer Thanks for the tip!

Unfortunately, `kaggle` requires the file `~/.kaggle/kaggle.json` to exist, otherwise the CLI throws an exception and ends the process with an error code.

In order to make `kaggle --help` not end with an error code, I had to create fake api credentials.  This is somewhat hacky, but still appears to work for simple things that don't involve actually hitting the API (like just calling `--help`).

I've confirmed this builds, so if this looks alright, I'd be happy to go ahead and merge this in.

------------------------------------------------

@GrahamcOfBorg build kaggle
