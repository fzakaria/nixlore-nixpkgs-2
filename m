From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.name-that-hash: init at 1.10
Date: Tue, 10 May 2022 07:26:02 +0000
Message-ID: <172296.rc868904421@nixpkgs.nixlore.dev>
In-Reply-To: <172296.patch.db30191b78bb@nixpkgs.nixlore.dev>
References: <172296@nixpkgs.nixlore.dev> <172296.patch.db30191b78bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172296#discussion_r868904421
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/name-that-hash/default.nix b/pkgs/development/python-modules/name-that-hash/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    repo = "Name-That-Hash";
> +    rev = version;
> +    hash = "sha256-3sddUPoC3NfKQzmNgqPf/uHaYN9VZBqsmV712uz1Phg=";
> +  };
> +
> +  # TODO remove on next update which bumps rich
> +  postPatch = ''
> +    sed -i 's|rich = ">=9.9,<11.0"|rich = ">=9.9"|g' pyproject.toml

With `substituteInPlace` would do the same as `sed`.
