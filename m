From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "use sqlalchemy 1.3.x for mautrix-telegram"
Date: Mon, 21 Jun 2021 21:47:25 +0000
Message-ID: <127707.rc655726122@nixpkgs.nixlore.dev>
In-Reply-To: <127707.patch.4454186865c7@nixpkgs.nixlore.dev>
References: <127707@nixpkgs.nixlore.dev> <127707.patch.4454186865c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127707#discussion_r655726122
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mautrix-telegram/default.nix b/pkgs/servers/mautrix-telegram/default.nix
> @@ -1,18 +1,28 @@
>  { lib, python3, mautrix-telegram, fetchFromGitHub }:
>  
> -with python3.pkgs;
> -
>  let
> +  python = python3.override {
> +    packageOverrides = self: super: {
> +      sqlalchemy = super.sqlalchemy.overridePythonAttrs (oldAttrs: rec {

```suggestion
    packageOverrides = final: prev: {
      sqlalchemy = prev.sqlalchemy.overridePythonAttrs (oldAttrs: rec {
```
