From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: matrix-registration: init 1.0.0.dev4
Date: Sat, 26 Dec 2020 19:57:46 +0000
Message-ID: <107654.rc549025962@nixpkgs.nixlore.dev>
In-Reply-To: <107654.patch.8d1983120d4a@nixpkgs.nixlore.dev>
References: <107654@nixpkgs.nixlore.dev> <107654.patch.8d1983120d4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107654#discussion_r549025962
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-registration/default.nix b/pkgs/servers/matrix-registration/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +with python3Packages;
> +let
> +  # officially supported database drivers
> +  dbDrivers = [
> +    psycopg2
> +    # sqlite driver is already shipped with python by default
> +  ];

```suggestion
let
  # officially supported database drivers
  dbDrivers = with python3Packages; [
    psycopg2
    # sqlite driver is already shipped with python by default
  ];
```
