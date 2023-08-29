From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.debianbts: init at 4.0.1
Date: Tue, 29 Aug 2023 18:55:00 +0000
Message-ID: <252173.rc1309229283@nixpkgs.nixlore.dev>
In-Reply-To: <252173.rc1309153175@nixpkgs.nixlore.dev>
References: <252173@nixpkgs.nixlore.dev> <252173.rc1309153175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252173#discussion_r1309229283
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysimplesoap/default.nix b/pkgs/development/python-modules/pysimplesoap/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  propagatedBuildInputs = [
> +    m2crypto
> +  ];
> +
> +  patches =
> +    let
> +      debianRevision = "5";  # The Debian package revision we get patches from
> +      fetchDebianPatch = { name, hash }: fetchpatch {

Not as-is, obviously: I hardcoded the specific repo URL etc.
... but yeah, based on the massive output from `rg 'salsa\.debian\.org/.*\.patch'`, I guess there's a common need to retrieve patches from `salsa.d.o`.

However I'm not sure I'd be up for going through all the things that fetch patches from salsa, check what are their needs etc. and write something that's generic-enough to be useful but specific-enough to be more convenient than raw `fetchpatch`.
