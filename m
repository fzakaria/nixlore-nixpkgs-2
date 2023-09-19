From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Tue, 19 Sep 2023 07:24:15 +0000
Message-ID: <249464.rc1329684197@nixpkgs.nixlore.dev>
In-Reply-To: <249464.rc1305967323@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev> <249464.rc1305967323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1329684197
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kikit/solidpython/default.nix b/pkgs/development/python-modules/kikit/solidpython/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    ply
> +    setuptools
> +    euclid3
> +
> +    prettytable
> +    oldPypng

@SuperSandro2000, I'm not sure I understand your comment. We did *not* put `oldPypng` (or `solidPython`) in `pythonPackages`. Is the concern here about transitive dependencies (that is, someone using `kikit` (which depends on `solidPython` and this `oldPypng`) could run into issues if they also try to use a newer version of `pypng` as well)?

That does seem problematic, but is there anything we can do about that? In practice, we mostly expect people to use this kikit library inside of the kicad project, so the risk of this conflict may be low.
