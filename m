From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: make the build reproducible
Date: Sat, 31 Dec 2022 23:55:30 +0000
Message-ID: <208103.rc1059689552@nixpkgs.nixlore.dev>
In-Reply-To: <208103.patch.90c4a2ebc351@nixpkgs.nixlore.dev>
References: <208103@nixpkgs.nixlore.dev> <208103.patch.90c4a2ebc351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208103#discussion_r1059689552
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

```suggestion
  codegenLua = let
    deterministicLuajit = lua.override {
      deterministicStringIds = true;
      self = deterministicLuajit;
     };
  in
    if lua.pkgs.isLuaJIT then
      deterministicLuajit.withPackages (ps: with ps; [ mpack lpeg ])
    else
      lua;
```
a tiny reformat can make wonders for readability
