From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] code-browser 8.0
Date: Wed, 15 Dec 2021 15:50:03 +0000
Message-ID: <150424.rc769755607@nixpkgs.nixlore.dev>
In-Reply-To: <150424.patch.3a4bb069a0c4@nixpkgs.nixlore.dev>
References: <150424@nixpkgs.nixlore.dev> <150424.patch.3a4bb069a0c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150424#discussion_r769755607
X-GitHub-Login: ryantm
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

It looks to me like this deriviation will fail to build if you do not specify one of the `withX` options. It also looks like it won't behave correctly if you specify more than one. I think you should add assertions that assert exactly one of the `withX` options is true.
