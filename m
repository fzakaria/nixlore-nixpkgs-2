From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Wed, 28 Sep 2022 19:56:04 +0000
Message-ID: <192285.rc982807812@nixpkgs.nixlore.dev>
In-Reply-To: <192285.patch.a6f1bae94614@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.patch.a6f1bae94614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r982807812
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/akkoma/default.nix b/pkgs/servers/akkoma/default.nix
> @@ -0,0 +1,215 @@
> [...]
> +        src = fetchFromGitHub {
> +          owner = "msantos";
> +          repo = "crypt";
> +          rev = "f75cd55325e33cbea198fb41fe41871392f8fb76";
> +          sha256 = "sha256-ZYhZTe7cTITkl8DZ4z2IOlxTX5gnbJImu/lVJ2ZjR1o=";
> +        };
> +
> +        postInstall = "mv $out/lib/erlang/lib/crypt-${version}/priv/{source,crypt}.so";

```suggestion
        postInstall = ''
          mv $out/lib/erlang/lib/crypt-${version}/priv/{source,crypt}.so
        '';
```
