From: "reedrw" <reedrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shticker-book-unwritten: init at 1.0.3
Date: Sat, 20 Mar 2021 00:19:21 +0000
Message-ID: <115422.rc598032673@nixpkgs.nixlore.dev>
In-Reply-To: <115422.rc598002301@nixpkgs.nixlore.dev>
References: <115422@nixpkgs.nixlore.dev> <115422.rc598002301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115422#discussion_r598032673
X-GitHub-Login: reedrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/shticker-book-unwritten/default.nix b/pkgs/games/shticker-book-unwritten/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  meta = with lib; {
> +    description = "Minimal CLI launcher for the Toontown Rewritten MMORPG";
> +    homepage = "https://github.com/JonathanHelianthicusDoe/shticker_book_unwritten";
> +    license = licenses.gpl3Plus;
> +    maintainers = [ maintainers.reedrw ];
> +    platforms = platforms.linux;
> +  };
> +}

I like using `mkDerivation` because if I just use `buildFHSUserEnv` without it, the binary in the package will be whatever `name` was set to. In this case it will output `./result/bin/shticker-book-unwritten-fhs-1.0.3`, when it should be `./result/bin/shticker_book_unwritten` as per the output of the Rust build.

I suppose I could just set the `name` to what I want the name of the binary to be, as [lutris](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/lutris/fhsenv.nix#L15) does, to use another example from nixpkgs, but I like the package having a version number at the end of the package name for people who use `nix-env` (ex: `shticker-book-unwritten-1.0.3` vs just `shticker_book_unwritten`).
