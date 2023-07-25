From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] sphinx: 5.3.0 -> 7.0.1
Date: Tue, 25 Jul 2023 15:33:10 +0000
Message-ID: <244625.rc1273735856@nixpkgs.nixlore.dev>
In-Reply-To: <244625.patch.fb4a272a2a6f@nixpkgs.nixlore.dev>
References: <244625@nixpkgs.nixlore.dev> <244625.patch.fb4a272a2a6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244625#discussion_r1273735856
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
> @@ -30,38 +30,39 @@
> [...]
> +# Change ä to æ in file names, since ä can be encoded multiple ways on different
> +# filesystems, leading to different hashes on different platforms.
> +let normalizeFileNames = ''
> +  cd "$out";
> +  mv tests/roots/test-images/{testimäge,testimæge}.png
> +  sed -i 's/testimäge/testimæge/g' tests/{test_build*.py,roots/test-images/index.rst}
> +'';
> +in

```suggestion

```
