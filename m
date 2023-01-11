From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aaxtomp3: use resholve not PATH
Date: Wed, 11 Jan 2023 03:15:28 +0000
Message-ID: <209620.rc1066537067@nixpkgs.nixlore.dev>
In-Reply-To: <209620.patch.3cff1da83480@nixpkgs.nixlore.dev>
References: <209620@nixpkgs.nixlore.dev> <209620.patch.3cff1da83480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209620#discussion_r1066537067
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/aaxtomp3/default.nix b/pkgs/applications/audio/aaxtomp3/default.nix
> @@ -36,17 +27,51 @@ stdenv.mkDerivation rec {
> [...]
> +      ncurses
> +    ];
> +    keep."$call" = true;
> +    fix = {
> +      "$FIND" = [ "find" ];
> +      "$GREP" = [ "grep" ];
> +      "$SED" = [ "sed" ];
> +    };

```suggestion
     "$AAXTOMP3" = [ "${placeholder "out"}/bin/aaxtomp3" ];
    };
```

See explanation before. Now it points to the right place :)
