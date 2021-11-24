From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Register moz-phab package and dependencies
Date: Wed, 24 Nov 2021 23:13:03 +0000
Message-ID: <146430.rc756474213@nixpkgs.nixlore.dev>
In-Reply-To: <146430.rc753315898@nixpkgs.nixlore.dev>
References: <146430@nixpkgs.nixlore.dev> <146430.rc753315898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146430#discussion_r756474213
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/moz-phab/default.nix b/pkgs/applications/misc/moz-phab/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    sha256 = "sha256-uKoMMSp5AIvB1qTRYAh7n1+2dDLneFbssfkfTTshfcs=";
> +  };
> +
> +  patches = [
> +    # Relax python-hglib requirement
> +    # https://phabricator.services.mozilla.com/D131618
> +    ./D131618.diff
> +  ];

Patching python dependencies using patches often creates merge conflicts when pinning changes. Using substituteInPlace avoids that if the patches line does not change.
