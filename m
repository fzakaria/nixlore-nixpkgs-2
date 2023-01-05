From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: make the build reproducible
Date: Thu, 05 Jan 2023 12:35:25 +0000
Message-ID: <208103.rc1062425421@nixpkgs.nixlore.dev>
In-Reply-To: <208103.rc1059689552@nixpkgs.nixlore.dev>
References: <208103@nixpkgs.nixlore.dev> <208103.rc1059689552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208103#discussion_r1062425421
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
> @@ -19,6 +20,16 @@ let
> [...]
> +      then
> +        let deterministicLuajit =
> +          lua.override {
> +            deterministicStringIds = true;
> +            self = deterministicLuajit;
> +          };
> +        in deterministicLuajit.withPackages(ps: [ ps.mpack ps.lpeg ])
> +      else lua;

I guess I never look at such things or it doesn't bother me.
