From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soldat-unstable: init at unstable-2020-11-26; gamenetworkingsockets: init at 1.2.0
Date: Tue, 05 Jan 2021 01:08:20 +0000
Message-ID: <108436.rc551659764@nixpkgs.nixlore.dev>
In-Reply-To: <108436.patch.6440b8df9101@nixpkgs.nixlore.dev>
References: <108436@nixpkgs.nixlore.dev> <108436.patch.6440b8df9101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108436#discussion_r551659764
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/soldat-unstable/default.nix b/pkgs/games/soldat-unstable/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    for f in client/Makefile server/Makefile; do
> +      # unportable uname invocation
> +      substituteInPlace "$f" --replace "uname -p" "uname -m"
> +      # broken rpath settings
> +      substituteInPlace "$f" --replace "-k-rpath -k'\\\$\$ORIGIN/'" ""

```suggestion
      # fix unportable uname invocation and broken rpath settings
      substituteInPlace "$f" \
        --replace "uname -p" "uname -m" \
        --replace "-k-rpath -k'\\\$\$ORIGIN/'" ""
```
