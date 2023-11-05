From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jazz2: switch to finalAttrs, use runCommandLocal for content, migrate to by-name
Date: Sun, 05 Nov 2023 22:05:38 +0000
Message-ID: <259774.rc1382658566@nixpkgs.nixlore.dev>
In-Reply-To: <259774.patch.80aced8d5cb1@nixpkgs.nixlore.dev>
References: <259774@nixpkgs.nixlore.dev> <259774.patch.80aced8d5cb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259774#discussion_r1382658566
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jazz2-content/package.nix b/pkgs/by-name/ja/jazz2-content/package.nix
> @@ -0,0 +1,16 @@
> [...]
> +, runCommandLocal
> +}:
> +
> +runCommandLocal "jazz2-content"
> +{
> +  inherit (jazz2) version src;
> +
> +  meta = jazz2.meta // {

Forgot that this now also propagates to over here, sorry.
```suggestion
  meta = (builtins.removeAttrs jazz2.meta ["mainProgram"]) // {
```
