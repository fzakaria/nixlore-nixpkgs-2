From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickfix: init at 1.15.1
Date: Fri, 04 Dec 2020 12:30:58 +0000
Message-ID: <105843.rc536065911@nixpkgs.nixlore.dev>
In-Reply-To: <105843.patch.d9c217495ce0@nixpkgs.nixlore.dev>
References: <105843@nixpkgs.nixlore.dev> <105843.patch.d9c217495ce0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105843#discussion_r536065911
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quickfix/default.nix b/pkgs/development/libraries/quickfix/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  configureFlags = [
> +    "--enable-shared=yes"
> +    "--enable-static=yes"
> +  ];
> +
> +  # This patch is from https://github.com/quickfix/quickfix/commit/a46708090444826c5f46a5dbf2ba4b069b413c58
> +  # which fixes all files in src, but not in UnitTests++
> +  patches = [ ./cpp17-fix-a46708.patch ];

Please use fetchpatch which downloads and normalizes the patch instead of adding such a large file to the repo.
