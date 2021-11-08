From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pygame: 2.0.1 -> 2.1.0
Date: Mon, 08 Nov 2021 10:42:35 +0000
Message-ID: <136009.rc744601466@nixpkgs.nixlore.dev>
In-Reply-To: <136009.patch.55b68d31884a@nixpkgs.nixlore.dev>
References: <136009@nixpkgs.nixlore.dev> <136009.patch.55b68d31884a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136009#discussion_r744601466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/timidity/default.nix b/pkgs/tools/misc/timidity/default.nix
> @@ -29,12 +44,14 @@ stdenv.mkDerivation rec {
>      cp ${./timidity.cfg} $out/share/timidity/timidity.cfg
>      tar --strip-components=1 -xf $instruments -C $out/share/timidity/
>    '';
> +  # This fixup step is unnecessary and fails on Darwin
> +  dontRewriteSymlinks = true;

```suggestion
  dontRewriteSymlinks = stdenv.isDarwin;
```
