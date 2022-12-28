From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mir: init at 2.11.0
Date: Wed, 28 Dec 2022 14:46:41 +0000
Message-ID: <207534.rc1058396206@nixpkgs.nixlore.dev>
In-Reply-To: <207534.patch.51f8a13f81f7@nixpkgs.nixlore.dev>
References: <207534@nixpkgs.nixlore.dev> <207534.patch.51f8a13f81f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207534#discussion_r1058396206
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mir/default.nix b/pkgs/servers/mir/default.nix
> @@ -0,0 +1,126 @@
> [...]
> +    xorg.libXau
> +    xorg.libXcursor
> +    xorg.libXdmcp
> +    xorg.libXrender
> +    xorg.xorgproto
> +  ];
> +
> +  buildFlags = [ "all" "doc" ];

Might make sense to split into some outputs to cut down the size abit now that docs are getting built as well.

Current:
```
↪ nix --extra-experimental-features nix-command path-info -sh /nix/store/g3x4v356ms9dgmcbjbkw4fmal52gnjg9-mir-2.10.0
/nix/store/g3x4v356ms9dgmcbjbkw4fmal52gnjg9-mir-2.10.0	 21.2M
```

`outputs = [ "out" "dev" "doc" ];`:
```
↪ nix --extra-experimental-features nix-command path-info -sh /nix/store/wa9fkqzb10zfxlymg11z115mfb058fyk-mir-2.10.0 /nix/store/18rnz36g6
3wha0lqkvsfj525nh9v6n5p-mir-2.10.0-dev /nix/store/q3nmik9bl1i2rnblnv9wwm7ca19fm4r1-mir-2.10.0-doc
/nix/store/wa9fkqzb10zfxlymg11z115mfb058fyk-mir-2.10.0    	 12.6M
/nix/store/18rnz36g63wha0lqkvsfj525nh9v6n5p-mir-2.10.0-dev	508.7K
/nix/store/q3nmik9bl1i2rnblnv9wwm7ca19fm4r1-mir-2.10.0-doc	  8.1M
```
