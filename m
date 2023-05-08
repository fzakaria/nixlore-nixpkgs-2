From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/62] With lib is bad
Date: Mon, 08 May 2023 00:17:29 +0000
Message-ID: <229030.rc1186939216@nixpkgs.nixlore.dev>
In-Reply-To: <229030@nixpkgs.nixlore.dev>
References: <229030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229030#discussion_r1186939216
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pgjwt.nix b/nixos/tests/pgjwt.nix
> @@ -1,17 +1,13 @@
> [...]
>  
>    nodes = {
>      master = { ... }:
>      {
>        services.postgresql = {
>          enable = true;
> -        extraPlugins = [ pgjwt pgtap ];
> +        extraPlugins = [ pkgs.pgjwt pkgs.pgtap ];

```suggestion
        extraPlugins = with pkgs; [ pgjwt pgtap ];
```
