From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hunter: init at 1.3.5
Date: Wed, 28 Apr 2021 11:27:23 +0000
Message-ID: <120084.rc622083616@nixpkgs.nixlore.dev>
In-Reply-To: <120084.patch.c14752e34573@nixpkgs.nixlore.dev>
References: <120084@nixpkgs.nixlore.dev> <120084.patch.c14752e34573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120084#discussion_r622083616
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hunter/default.nix b/pkgs/applications/misc/hunter/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  cargoSha256 = "sha256-Bd/gilebxC4H+/1A41OSSfWBlHcSczsFcU2b+USnI74=";
> +
> +  meta = with lib; {
> +    description = "The fastest file manager in the galaxy!";
> +    homepage = "https://github.com/rabite0/hunter";
> +    license = licenses.wtfpl;
> +    maintainers = with maintainers; [ fufexan ];
> +  };

Doesn't seem to build on ARM, [see OfBorg logs](https://logs.nix.ci/?key=nixos/nixpkgs.120084&attempt_id=77affb68-aed1-4d4a-b19d-557f3eacb5d3).
```suggestion
    # error[E0308]: mismatched types
    # --> src/files.rs:502:62
    # expected raw pointer `*const u8`, found raw pointer `*const i8`
    broken = stdenv.isAarch64;
  };
```
