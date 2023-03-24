From: "COLAMAroro" <COLAMAroro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Fri, 24 Mar 2023 14:29:04 +0000
Message-ID: <221862.rc1147657254@nixpkgs.nixlore.dev>
In-Reply-To: <221862.rc1147437082@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev> <221862.rc1147437082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#discussion_r1147657254
X-GitHub-Login: COLAMAroro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pulsar/default.nix b/pkgs/applications/editors/pulsar/default.nix
> @@ -0,0 +1,180 @@
> [...]
> +
> +  '' + lib.optionalString (stdenv.hostPlatform.system == "x86_64-linux") ''
> +    # Replace the bundled git with the one from nixpkgs
> +    dugite=$opt/resources/app.asar.unpacked/node_modules/dugite
> +    rm -f $dugite/git/bin/git
> +    ln -s ${git}/bin/git $dugite/git/bin/git
> +    rm -f $dugite/git/libexec/git-core/git
> +    ln -s ${git}/bin/git $dugite/git/libexec/git-core/git

After giving a try with `git` in the path, `dugite` expect to use his own (but not working on NixOS) bundled `git`.
