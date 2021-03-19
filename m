From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shticker-book-unwritten: init at 1.0.3
Date: Fri, 19 Mar 2021 22:19:04 +0000
Message-ID: <115422.rc598002301@nixpkgs.nixlore.dev>
In-Reply-To: <115422.patch.897cbe092899@nixpkgs.nixlore.dev>
References: <115422@nixpkgs.nixlore.dev> <115422.patch.897cbe092899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115422#discussion_r598002301
X-GitHub-Login: jonringer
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

I think this should be possible
```suggestion
  in buildFHSUserEnv {
    name = "${pname}-fhs-${version}";
    targetPkgs = pkgs: with pkgs; [
      alsaLib
      libX11
      libXext
      libglvnd
      shticker-book-unwritten-unwrapped
    ];
    runScript = "shticker_book_unwritten";
  };

  meta = with lib; {
    description = "Minimal CLI launcher for the Toontown Rewritten MMORPG";
    homepage = "https://github.com/JonathanHelianthicusDoe/shticker_book_unwritten";
    license = licenses.gpl3Plus;
    maintainers = [ maintainers.reedrw ];
    platforms = platforms.linux;
  };
}
```
