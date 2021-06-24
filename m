From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-branchless: init at 0.3.2
Date: Thu, 24 Jun 2021 10:33:30 +0000
Message-ID: <127971.rc657828913@nixpkgs.nixlore.dev>
In-Reply-To: <127971.patch.d22a56122503@nixpkgs.nixlore.dev>
References: <127971@nixpkgs.nixlore.dev> <127971.patch.d22a56122503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127971#discussion_r657828913
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-branchless/default.nix b/pkgs/applications/version-management/git-and-tools/git-branchless/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +    # Tests in general hardcode `git` location.
> +    sed -i -e "s|/usr/bin/git|${git}/bin/git|" ./src/testing.rs
> +  '';
> +
> +  preCheck = ''
> +    # Tests require path to git.
> +    export PATH_TO_GIT=${git}/bin/git

That will not work for cross compilation.
