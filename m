From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lesbar: init at 1.1.0
Date: Sat, 07 Oct 2023 13:42:47 +0000
Message-ID: <259581.rc1349523022@nixpkgs.nixlore.dev>
In-Reply-To: <259581.patch.0eb06a8d376d@nixpkgs.nixlore.dev>
References: <259581@nixpkgs.nixlore.dev> <259581.patch.0eb06a8d376d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259581#discussion_r1349523022
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/lesbar/default.nix b/pkgs/applications/window-managers/lesbar/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  fetchFromSourcehut,
> +  pkgs,
> +}:
> +stdenv.mkDerivation (finalAttrs: let
> +  version = "1.1.0";
> +in {
> +  inherit version;
> +  pname = "lesbar";

I think you should use this instead:
```
stdenv.mkDerivation rec {
  pname = "lesbar";
  version = "1.10";
  ...
```
rec allows you to use attributes defined in the same scope
