From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devito: init at unstable-2022-04-22
Date: Mon, 25 Apr 2022 16:13:47 +0000
Message-ID: <165484.rc857802596@nixpkgs.nixlore.dev>
In-Reply-To: <165484.patch.13dc1f09adae@nixpkgs.nixlore.dev>
References: <165484@nixpkgs.nixlore.dev> <165484.patch.13dc1f09adae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165484#discussion_r857802596
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/contexttimer/default.nix b/pkgs/development/python-modules/contexttimer/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "brouberol";
> +    repo = "contexttimer";
> +    rev = "v${version}";
> +    sha256 = "sha256-pGgJNp+N41c7onDOv9t+iV5JJsXDIFtGMkbyoAyASQE=";
> +  };
> +
> +  patches = [ ./fix-print-and-import.patch ];

I think it is better to pull this fix using `fetchpatch` instead: https://github.com/brouberol/contexttimer/pull/16.

It is approved from the maintainer and all. So we don't need to commit the patch to the nixpkgs repository.

Here is the link of the patch: https://github.com/brouberol/contexttimer/commit/dd65871f3f25a523a47a74f2f5306c57048592b0.patch
