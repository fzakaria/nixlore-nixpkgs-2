From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] code-browser 8.0
Date: Wed, 15 Dec 2021 18:29:54 +0000
Message-ID: <150424.rc769890309@nixpkgs.nixlore.dev>
In-Reply-To: <150424.rc769755607@nixpkgs.nixlore.dev>
References: <150424@nixpkgs.nixlore.dev> <150424.rc769755607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150424#discussion_r769890309
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/code-browser/default.nix b/pkgs/applications/editors/code-browser/default.nix
> @@ -1,46 +1,55 @@
> [...]
> +    substituteInPlace libs/copper-ui/Makefile --replace "all: qt gtk gtk2" "all: qt"
> +  ''
> +  + lib.optionalString withGtk2 ''
> +    substituteInPlace libs/copper-ui/Makefile --replace "all: qt gtk gtk2" "all: gtk2"
> +  ''
> +  + lib.optionalString withGtk3 ''
> +    substituteInPlace libs/copper-ui/Makefile --replace "all: qt gtk gtk2" "all: gtk"
> +  ''

I've added an assertion, I guess there should be something like `onlyOneEnabled` somewhere, let me know if that's the case.
