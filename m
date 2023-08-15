From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ragnarwm: init at 1.3.1
Date: Tue, 15 Aug 2023 19:36:49 +0000
Message-ID: <247909.rc1295031104@nixpkgs.nixlore.dev>
In-Reply-To: <247909.patch.0482394fe0eb@nixpkgs.nixlore.dev>
References: <247909@nixpkgs.nixlore.dev> <247909.patch.0482394fe0eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247909#discussion_r1295031104
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/ragnarwm/default.nix b/pkgs/applications/window-managers/ragnarwm/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "ragnarwm";
> +  version = "1.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "cococry";
> +    repo = "Ragnar";
> +    rev = "4b485b78fefb7539b17b1115b3f75eb0c481ea55";

Preferred style is to use a `rev` that refers to the `version`, unless it's an unstable package (not using a release) or upstream has no / borked tags (in which case, it should likely have a comment explaining that fact).

```suggestion
    rev = finalAttrs.version;
```
