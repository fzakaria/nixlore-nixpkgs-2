From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: make the build reproducible
Date: Sun, 01 Jan 2023 14:59:00 +0000
Message-ID: <208103.rc1059762613@nixpkgs.nixlore.dev>
In-Reply-To: <208103.rc1059689552@nixpkgs.nixlore.dev>
References: <208103@nixpkgs.nixlore.dev> <208103.rc1059689552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208103#discussion_r1059762613
X-GitHub-Login: raboof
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

I don't agree this improves readability, as it increases the scope of the `deterministicLuajit` variable outside of the `lua.pkgs.isLuaJIT` condition.

Even if nix is lazy, so it doesn't matter runtime-wise, this hurts readability: now someone reading this code for a use case where `lua` is the regular lua and not luajit will be distracted by the introduction of a `deterministicLuajit` passing nonexistent parameter to the lua derivation, which then isn't used.
