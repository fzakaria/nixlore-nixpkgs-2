From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: init at 3.1.0
Date: Wed, 29 Jun 2022 13:49:28 +0000
Message-ID: <179467.rc909659974@nixpkgs.nixlore.dev>
In-Reply-To: <179467.rc909652438@nixpkgs.nixlore.dev>
References: <179467@nixpkgs.nixlore.dev> <179467.rc909652438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179467#discussion_r909659974
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/fastly/default.nix b/pkgs/misc/fastly/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-pMe9hsjxJ4zyzupUWWU2tc5sJb9xhIIdG/Xjh2d7XtY=";
> +    # The git commit is part of the `fastly version` original output;
> +    # leave that output the same in nixpkgs.
> +    leaveDotGit = true;
> +    postFetch = ''
> +      cd "$out"
> +      git rev-parse HEAD | head -c7 > $out/COMMIT

Yes, updated to use `git rev-parse --short HEAD`. It was giving me more characters than expected (because I was trying on Nixpkgs itself instead of on the fastly/cli repo), but I just learnt the width of `--short` is adaptative depending on the number of commits...
