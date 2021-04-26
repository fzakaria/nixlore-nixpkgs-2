From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] punes: init at unstable-2021-04-25
Date: Mon, 26 Apr 2021 11:42:53 +0000
Message-ID: <120618.rc620217868@nixpkgs.nixlore.dev>
In-Reply-To: <120618.patch.1fd6bf6a01c9@nixpkgs.nixlore.dev>
References: <120618@nixpkgs.nixlore.dev> <120618.patch.1fd6bf6a01c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120618#discussion_r620217868
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/punes/default.nix b/pkgs/misc/emulators/punes/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace configure.ac \
> +      --replace '`$PKG_CONFIG --variable=host_bins Qt5Core`/lrelease' '${qttools.dev}/bin/lrelease'
> +  '';
> +
> +  nativeBuildInputs = [ qttools autoreconfHook pkg-config cmake ];

```suggestion
  nativeBuildInputs = [ autoreconfHook cmake pkg-config qttools ];
```
