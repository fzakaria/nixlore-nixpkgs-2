From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam-tui: init at 0.1.0
Date: Wed, 12 May 2021 11:46:45 +0000
Message-ID: <122699.rc630966971@nixpkgs.nixlore.dev>
In-Reply-To: <122699.patch.7dd35786f375@nixpkgs.nixlore.dev>
References: <122699@nixpkgs.nixlore.dev> <122699.patch.7dd35786f375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122699#discussion_r630966971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam-tui/default.nix b/pkgs/games/steam-tui/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    repo = pname;
> +    rev = "${version}";
> +    sha256 = "sha256-UTXYlPecv0MVonr9zZwfwopfC/Fdch/ZSCxqgUsem40=";
> +  };
> +
> +  cargoSha256 = "sha256-VYBzwDLSV4N4qt2dNgIS399T2HIbPTdQ2rDIeheLlfo=";
> +
> +  buildInputs = [ steamcmd steam-run-native ] ++ lib.lists.optional withWine wine;

```suggestion
  buildInputs = [ steamcmd steam-run-native ]
    ++ lib.optional withWine wine;
```
