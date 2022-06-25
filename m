From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regpg: init at 1.11
Date: Sat, 25 Jun 2022 14:10:45 +0000
Message-ID: <178526.rc906688715@nixpkgs.nixlore.dev>
In-Reply-To: <178526.patch.5efa54db61ec@nixpkgs.nixlore.dev>
References: <178526@nixpkgs.nixlore.dev> <178526.patch.5efa54db61ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178526#discussion_r906688715
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/regpg/default.nix b/pkgs/tools/security/regpg/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ git perlEnv ];
> +
> +  postPatch = ''
> +    patchShebangs ./
> +    substituteInPlace util/insert-here.pl \
> +      --replace 'qx(git describe)' '"${version}"'

`git describe` outputs the tag name, so this should be `rev` as used in the fetcher rather than `version`
