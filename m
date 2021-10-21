From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk17: init at 17.0.1+12
Date: Thu, 21 Oct 2021 18:04:48 +0000
Message-ID: <140257.rc733928218@nixpkgs.nixlore.dev>
In-Reply-To: <140257.rc731241827@nixpkgs.nixlore.dev>
References: <140257@nixpkgs.nixlore.dev> <140257.rc731241827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140257#discussion_r733928218
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/17.nix b/pkgs/development/compilers/openjdk/17.nix
> @@ -0,0 +1,160 @@
> [...]
> +      # Remove some broken manpages.
> +      rm -rf $out/lib/openjdk/man/ja*
> +
> +      # Mirror some stuff in top-level.
> +      mkdir -p $out/share
> +      ln -s $out/lib/openjdk/include $out/include
> +      ln -s $out/lib/openjdk/man $out/share/man
> +      ln -s $out/lib/openjdk/lib/src.zip $out/lib/src.zip

> There doesn't seem to be any bug in the issue tracker related to this

That is a really bad metric. There are enough issues in NixOS which do not have an issue and there are people like me which never create issues for problems and just fix the issue.

> it would IMO be more of an issue than a potential clash with multiple jdks in profile. 

That would still be an issue if it would be under /lib/openjdk. It would need to be moved to a versioned directory which is also not great. For now I would just merge this PR until we have a better way to fix this.
