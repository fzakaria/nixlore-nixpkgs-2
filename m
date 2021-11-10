From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dcpomatic: init at 2.15.171
Date: Wed, 10 Nov 2021 19:32:41 +0000
Message-ID: <144680.rc746924652@nixpkgs.nixlore.dev>
In-Reply-To: <144680.patch.a22842e7334c@nixpkgs.nixlore.dev>
References: <144680@nixpkgs.nixlore.dev> <144680.patch.a22842e7334c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144680#discussion_r746924652
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdcp/default.nix b/pkgs/development/libraries/libdcp/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +, dcpomatic
> +}:
> +
> +let
> +  openjpeg-patched = openjpeg.overrideAttrs (origAttrs: let
> +    origPatches = if origAttrs ? patches then origAttrs.patches else [];
> +  in {
> +    patches = origPatches ++ [(fetchpatch {

```suggestion
  openjpeg-patched = openjpeg.overrideAttrs (origAttrs: {
    patches = (origAttrs.patches or [ ]) ++ [
      (fetchpatch {
```
