From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kitty: 0.26.2 -> 0.26.5
Date: Fri, 06 Jan 2023 15:22:58 +0000
Message-ID: <208251.rc1063528464@nixpkgs.nixlore.dev>
In-Reply-To: <208251.patch.3126ef6a4084@nixpkgs.nixlore.dev>
References: <208251@nixpkgs.nixlore.dev> <208251.patch.3126ef6a4084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208251#discussion_r1063528464
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -218,6 +219,7 @@ buildPythonApplication rec {
>      license = licenses.gpl3Only;
>      changelog = "https://sw.kovidgoyal.net/kitty/changelog/";
>      platforms = platforms.darwin ++ platforms.linux;
> -    maintainers = with maintainers; [ tex rvolosatovs Luflosi ];
> +    broken = (stdenv.isDarwin && stdenv.isx86_64);

```suggestion
    broken = stdenv.isDarwin && stdenv.isx86_64;
```
