From: "COLAMAroro" <COLAMAroro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Mon, 27 Mar 2023 09:33:09 +0000
Message-ID: <221862.rc1149047082@nixpkgs.nixlore.dev>
In-Reply-To: <221862.rc1147437082@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev> <221862.rc1147437082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#discussion_r1149047082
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

Sadly it doesn't, instead complaining that it can't find `git`
