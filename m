From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs.lib: add mapDefaultSystem/mapSystem
Date: Sat, 29 May 2021 14:41:15 +0000
Message-ID: <124866.rc641946484@nixpkgs.nixlore.dev>
In-Reply-To: <124866.patch.6d6bc9f70b96@nixpkgs.nixlore.dev>
References: <124866@nixpkgs.nixlore.dev> <124866.patch.6d6bc9f70b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124866#discussion_r641946484
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/flake-utils.nix b/lib/flake-utils.nix
> @@ -0,0 +1,63 @@
> [...]
> +       {
> +         description = "Flake demo";
> +
> +         inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
> +
> +         outputs = { self, nixpkgs, flake-utils }:
> +           nixpkgs.lib.eachDefaultSystem (pkgs:
> +             rec {

Ooh, this is tricky. We should be careful with scope. `rec` is not careful with scope.
I'd prefer a callback argument that comes from `self`. That makes the function potentially useful in other places than the root of a flake `outputs` body as well.
