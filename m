From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hikari: init at 2.0.0.dev124
Date: Sun, 02 Jul 2023 08:54:34 +0000
Message-ID: <232557.rc1249364447@nixpkgs.nixlore.dev>
In-Reply-To: <232557.rc1244559289@nixpkgs.nixlore.dev>
References: <232557@nixpkgs.nixlore.dev> <232557.rc1244559289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232557#discussion_r1249364447
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hikari/README.md b/pkgs/development/python-modules/hikari/README.md
> @@ -0,0 +1,5 @@
> +# python3Packages.hikari
> +## Updating
> +The package build process requires a Git commit hash. This has been semi-automated by a script.
> +
> +Update the revision like normal, then run `./update_git_hash.sh $GIT_TAG`, where `$GIT_TAG` is the version number. This uses `sed` to update the Git hash that is specified at the top of `./default.nix`.

Yeah, bit that's due the fact, as there are several updaters around depending on what to do. I guess here a c&p from another updatescript from nixpkgs that loads a release from GH (random example that I placed there some time ago  https://github.com/NixOS/nixpkgs/blob/1633496c639c8f2f0019877218d3a109902fc70d/pkgs/applications/office/portfolio/default.nix#L64) and your script after that should (not tested) give the expected result. You can run the updater also by your own, thus you can test if a update works properly, drop an older version im the default.nix, run the updater for the package and then check if it's the result you are expecting
Running the updater should be something like
`nix-shell maintainers/scripts/update.nix --argstr package <exposed package name>` (for the package name I am not 100% sue how that is crafted for python packages in that case). I hope that helps a bit. 🙂
