From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty-themes: init at unstable-2022-01-01
Date: Fri, 07 Jan 2022 17:36:54 +0000
Message-ID: <153505.rc780420551@nixpkgs.nixlore.dev>
In-Reply-To: <153505.patch.aae194d8b236@nixpkgs.nixlore.dev>
References: <153505@nixpkgs.nixlore.dev> <153505.patch.aae194d8b236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153505#discussion_r780420551
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/kitty-themes/default.nix b/pkgs/misc/kitty-themes/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    mv themes/*.conf $out
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/kovidgoyal/kitty-themes";
> +    description = "Themes for the kitty terminal emulator";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.darwin ++ platforms.linux;

One last suggestion from me:
```suggestion
    platforms = platforms.all;
```
Since this package contains no executable code, it should build on every architecture.
