From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Sat, 18 Mar 2023 16:13:23 +0000
Message-ID: <221862.rc1141044467@nixpkgs.nixlore.dev>
In-Reply-To: <221862.patch.aa4cf231c4d1@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev> <221862.patch.aa4cf231c4d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#discussion_r1141044467
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pulsar/default.nix b/pkgs/applications/editors/pulsar/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +      $opt/resources/app.asar.unpacked/node_modules/symbols-view/vendor/ctags-linux
> +
> +    # Replace the bundled git with the one from nixpkgs
> +    dugite=$opt/resources/app.asar.unpacked/node_modules/dugite
> +    rm -f $dugite/git/bin/git
> +    ln -s ${pkgs.git}/bin/git $dugite/git/bin/git
> +    rm -f $dugite/git/libexec/git-core/git
> +    ln -s ${pkgs.git}/bin/git $dugite/git/libexec/git-core/git

Do not access `pkgs` like this, add the packages that you need as inputs instead.
```suggestion
    rm -f $dugite/git/bin/git
    ln -s ${git}/bin/git $dugite/git/bin/git
    rm -f $dugite/git/libexec/git-core/git
    ln -s ${git}/bin/git $dugite/git/libexec/git-core/git
```
