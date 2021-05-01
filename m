From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/jellyfin: enhanced test
Date: Sat, 01 May 2021 12:59:18 +0000
Message-ID: <120548.rc624506861@nixpkgs.nixlore.dev>
In-Reply-To: <120548.patch.2ab88a31fe10@nixpkgs.nixlore.dev>
References: <120548@nixpkgs.nixlore.dev> <120548.patch.2ab88a31fe10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120548#discussion_r624506861
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/jellyfin.nix b/nixos/tests/jellyfin.nix
> @@ -1,16 +1,151 @@
> [...]
> +          MediaBrowser Client="NixOS Integration Tests", DeviceId="1337", Device="Apple II", Version="20.09"'';
> +
> +        # These use Python string interpolation, remember to use f""
> +        get = path: "curl --fail 'http://localhost:8096${path}' -H 'X-Emby-Authorization:{auth_header}'";
> +        post = path:
> +          "curl --fail -X POST 'http://localhost:8096${path}' -d '' -H 'X-Emby-Authorization:{auth_header}'";
> +        postWith = path: json:
> +          "curl --fail -X POST 'http://localhost:8096${path}' -d '@${json}' -H Content-Type:application/json -H 'X-Emby-Authorization:{auth_header}'";

Rather than doing this, please just define functions in Python. It's less confusing to read than repeatedly switching backwards and forwards in my mental context from Nix to Python.
